#!/usr/bin/env bash
# Tests de fumée : chaque service démarré est interrogé avec une vraie opération métier.
# Les services arrêtés sont ignorés (SKIP). Code de sortie ≠ 0 si au moins un test échoue.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1
[ -f .env ] && set -a && . ./.env && set +a

dc() { docker compose -p banking-addons -f compose.yml --profile all "$@"; }
running() { dc ps --status running --services 2>/dev/null | grep -qx "$1"; }

PASS=0 FAIL=0 SKIP=0
ok()   { printf '  \033[32mOK\033[0m    %s\n' "$*"; PASS=$((PASS+1)); }
ko()   { printf '  \033[31mECHEC\033[0m %s\n' "$*"; FAIL=$((FAIL+1)); }
skip() { printf '  \033[33mSKIP\033[0m  %s (service arrêté)\n' "$*"; SKIP=$((SKIP+1)); }

# retry <secondes> <commande…> : réessaie jusqu'au succès ou au délai
retry() {
  local max="$1"; shift
  local t=0
  until "$@" >/dev/null 2>&1; do
    t=$((t+2)); [ "$t" -ge "$max" ] && return 1; sleep 2
  done
}

echo "TigerBeetle"
if running tigerbeetle; then
  if [ -x .venv/bin/python ]; then
    if out=$(TIGERBEETLE_ADDRESS="127.0.0.1:${TIGERBEETLE_PORT:-3300}" .venv/bin/python scripts/tigerbeetle_demo.py 2>&1); then
      ok "démo lettre de crédit (fonds bloqués, rejet du dépassement, libération)"
    else
      ko "démo TigerBeetle"; echo "$out" | sed 's/^/        /'
    fi
  elif retry 20 bash -c "exec 3<>/dev/tcp/127.0.0.1/${TIGERBEETLE_PORT:-3300}"; then
    ok "port ${TIGERBEETLE_PORT:-3300} ouvert (./stack.sh py pour la démo complète)"
  else
    ko "port ${TIGERBEETLE_PORT:-3300} fermé"
  fi
else skip tigerbeetle; fi

echo "Temporal"
if running temporal; then
  if retry 60 curl -sf "http://127.0.0.1:${TEMPORAL_UI_PORT:-8233}/api/v1/namespaces" &&
     curl -sf "http://127.0.0.1:${TEMPORAL_UI_PORT:-8233}/api/v1/namespaces" | jq -e '[.namespaces[].namespaceInfo.name] | index("banking")' >/dev/null; then
    ok "namespace « banking » disponible (UI http://127.0.0.1:${TEMPORAL_UI_PORT:-8233})"
    if running tigerbeetle && [ -x .venv/bin/python ]; then
      for mode in conforme non-conforme; do
        if out=$(.venv/bin/python scripts/lc_workflow_demo.py "$mode" 2>&1); then
          ok "workflow de lettre de crédit (documents $mode) : Temporal + TigerBeetle"
        else
          ko "workflow de lettre de crédit ($mode)"; echo "$out" | tail -5 | sed 's/^/        /'
        fi
      done
    fi
  else ko "API Temporal / namespace banking"; fi
else skip temporal; fi

echo "Fineract et moteur de lettres de crédit"
if running fineract; then
  if retry 300 bash -c "curl -sf http://127.0.0.1:${FINERACT_PORT:-8480}/fineract-provider/actuator/health | jq -e '.status == \"UP\"'"; then
    ok "Fineract répond (UP)"
    if [ -x .venv/bin/python ] && [ -f trade-finance/target/mt700-cli.jar ] && running tigerbeetle && running temporal; then
      if out=$(.venv/bin/python scripts/lc_demo.py tout 2>&1); then
        ok "LC sur Fineract : conforme, refusée, fonds insuffisants, échec d'émission avec compensation"
      else
        ko "moteur de lettres de crédit"; echo "$out" | tail -12 | sed 's/^/        /'
      fi
    else
      echo "  SKIP  moteur LC (il faut ./stack.sh py, ./stack.sh mt700, TigerBeetle et Temporal démarrés)"
    fi
  else ko "Fineract ne répond pas après 5 minutes"; fi
else skip fineract; fi

echo "Moov ACH"
if running moov-ach; then
  base="http://127.0.0.1:${MOOV_ACH_PORT:-8182}"
  if retry 30 curl -sf "$base/files"; then
    id=$(curl -sf -X POST --data-binary "@scripts/testdata/ppd-debit.ach" "$base/files/create" | jq -r '.id // empty')
    if [ -n "$id" ] && curl -sf "$base/files/$id" | jq -e '.file.batches | length > 0' >/dev/null; then
      ok "fichier NACHA (PPD débit) créé et relu : $id"
    else ko "création/lecture d'un fichier ACH"; fi
  else ko "API ACH injoignable"; fi
else skip moov-ach; fi

echo "Moov Wire"
if running moov-wire; then
  base="http://127.0.0.1:${MOOV_WIRE_PORT:-8183}"
  if retry 30 curl -sf "$base/files"; then
    id=$(curl -sf -X POST --data-binary "@scripts/testdata/fedWireMessage-CustomerTransfer.txt" "$base/files/create" | jq -r '.id // empty')
    if [ -n "$id" ] && curl -sf "$base/files/$id/contents" | grep -q '{1500}'; then
      ok "message Fedwire créé et relu : $id"
    else ko "création/lecture d'un message Fedwire"; fi
  else ko "API Wire injoignable"; fi
else skip moov-wire; fi

echo "Watchman"
if running watchman; then
  base="http://127.0.0.1:${WATCHMAN_PORT:-8084}"
  if retry 240 bash -c "curl -sf $base/v2/listinfo | jq -e '.lists.us_ofac > 0'"; then
    n=$(curl -sf "$base/v2/search?type=person&name=Dmitry+Khoroshev&minMatch=0.80&limit=1" | jq '.entities | length')
    if [ "${n:-0}" -ge 1 ]; then ok "liste OFAC indexée, correspondance trouvée (score ≥ 0,80)"
    else ko "recherche de sanctions sans résultat"; fi
  else ko "liste OFAC non chargée après 4 min"; fi
else skip watchman; fi

echo "Kafka"
if running kafka; then
  topic="smoke-$(date +%s)"
  if retry 60 dc exec -T kafka /opt/kafka/bin/kafka-broker-api-versions.sh --bootstrap-server localhost:9092 &&
     echo "bonjour-$topic" | dc exec -T kafka /opt/kafka/bin/kafka-console-producer.sh --bootstrap-server localhost:9092 --topic "$topic" >/dev/null 2>&1 &&
     dc exec -T kafka /opt/kafka/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092 --topic "$topic" --from-beginning --max-messages 1 --timeout-ms 20000 2>/dev/null | grep -q "bonjour-$topic"; then
    ok "message produit puis consommé sur le topic $topic"
  else ko "aller-retour Kafka"; fi
else skip kafka; fi

echo "Besu"
if running besu; then
  rpc="http://127.0.0.1:${BESU_RPC_PORT:-8546}"
  call() { curl -sf -X POST -H 'Content-Type: application/json' --data "{\"jsonrpc\":\"2.0\",\"method\":\"$1\",\"params\":[],\"id\":1}" "$rpc" | jq -r .result; }
  if retry 90 bash -c "curl -sf -X POST -H 'Content-Type: application/json' --data '{\"jsonrpc\":\"2.0\",\"method\":\"eth_chainId\",\"params\":[],\"id\":1}' $rpc | jq -e .result"; then
    b1=$(call eth_blockNumber); sleep 6; b2=$(call eth_blockNumber)
    bal=$(curl -sf -X POST -H 'Content-Type: application/json' --data '{"jsonrpc":"2.0","method":"eth_getBalance","params":["0xfe3b557e8fb62b89f4916b721be55ceb828dbd73","latest"],"id":1}' "$rpc" | jq -r .result)
    if [ "$((b2))" -gt "$((b1))" ] && [ "$((bal))" -gt 0 ]; then
      ok "QBFT chainId $(($(call eth_chainId))) : blocs produits ($((b1)) → $((b2))), compte de test préfinancé"
    else ko "Besu ne produit pas de blocs (bloc $b1 → $b2, solde $bal)"; fi
  else ko "RPC Besu"; fi
else skip besu; fi

echo
echo "Résultat : $PASS OK, $FAIL échec(s), $SKIP ignoré(s)"
[ "$FAIL" -eq 0 ]
