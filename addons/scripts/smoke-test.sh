#!/usr/bin/env bash
# Tests de fumée : chaque service démarré est interrogé avec une vraie opération métier.
# Les services arrêtés sont ignorés (SKIP). Code de sortie ≠ 0 si au moins un test échoue.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1
[ -f .env ] && set -a && . ./.env && set +a

# Filtre facultatif : `./stack.sh test kubo opa` ne teste que ces services (les autres sont ignorés sans bruit).
ONLY="${*:-${ONLY:-}}"
in_scope() { [ -z "$ONLY" ] || [[ " $ONLY " == *" $1 "* ]]; }

dc() { docker compose -p banking-addons -f compose.yml --profile all "$@"; }
svc_up() { dc ps --status running --services 2>/dev/null | grep -qx "$1"; }
running() { in_scope "$1" && svc_up "$1"; }

PASS=0 FAIL=0 SKIP=0
ok()   { printf '  \033[32mOK\033[0m    %s\n' "$*"; PASS=$((PASS+1)); }
ko()   { printf '  \033[31mECHEC\033[0m %s\n' "$*"; FAIL=$((FAIL+1)); }
skip() { [ -n "$ONLY" ] && return 0; printf '  \033[33mSKIP\033[0m  %s (service arrêté)\n' "$*"; SKIP=$((SKIP+1)); }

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

# ── Plan AVANGARD : socle ───────────────────────────────────────────────────────────────────
echo "OpenBao"
if running openbao; then
  base="http://127.0.0.1:${OPENBAO_PORT:-18200}"; tok="${OPENBAO_DEV_TOKEN:-avangard-dev-token}"
  if retry 40 curl -sf "$base/v1/sys/health"; then
    v="smoke-$(date +%s)"
    if curl -sf -X POST -H "X-Vault-Token: $tok" -d "{\"data\":{\"k\":\"$v\"}}" "$base/v1/secret/data/avangard-smoke" >/dev/null &&
       [ "$(curl -sf -H "X-Vault-Token: $tok" "$base/v1/secret/data/avangard-smoke" | jq -r .data.data.k)" = "$v" ]; then
      ok "secret écrit puis relu (kv v2 ; mode dev : stockage en mémoire)"
    else ko "écriture/lecture d'un secret"; fi
  else ko "OpenBao injoignable"; fi
else skip openbao; fi

echo "Open Policy Agent"
if running opa; then
  base="http://127.0.0.1:${OPA_PORT:-18181}"
  dec() { curl -sf -X POST -d "{\"input\":$2}" "$base/v1/data/avangard/$1" | jq -r '.result'; }
  good='{"operation_id":"op-1","maker":"alice","checker":"bob","checker_roles":["checker"],"amount":1000,"currency":"EUR"}'
  self='{"operation_id":"op-2","maker":"alice","checker":"alice","checker_roles":["checker"],"amount":1000,"currency":"EUR"}'
  big='{"operation_id":"op-3","maker":"alice","checker":"bob","checker_roles":["checker"],"amount":90000,"currency":"EUR"}'
  if retry 40 curl -sf "$base/health"; then
    if [ "$(dec payments/allow "$good")" = true ] && [ "$(dec payments/allow "$self")" = false ] &&
       [ "$(dec payments/allow "$big")" = false ] &&
       [ "$(dec access/allow '{"roles":["marketing"],"service":"ledger"}')" = false ] &&
       [ "$(dec access/allow '{"roles":["lc-engine"],"service":"core-banking"}')" = true ]; then
      ok "quatre yeux, plafond de trésorerie et cloisonnement marketing → grand livre appliqués"
    else ko "décisions de politique inattendues"; fi
  else ko "OPA injoignable"; fi
else skip opa; fi

echo "NATS JetStream"
if running nats; then
  mon="http://127.0.0.1:${NATS_MONITOR_PORT:-18222}"
  if retry 30 curl -sf "$mon/healthz"; then
    if curl -sf "$mon/jsz" | jq -e '.config.store_dir' >/dev/null; then
      if command -v nats >/dev/null 2>&1; then
        srv="nats://127.0.0.1:${NATS_PORT:-14222}"; msg="smoke-$(date +%s)"
        nats --server "$srv" stream rm SMOKE -f >/dev/null 2>&1 || true
        if nats --server "$srv" stream add SMOKE --subjects 'smoke.>' --storage memory --defaults >/dev/null 2>&1 &&
           nats --server "$srv" pub smoke.test "$msg" >/dev/null 2>&1 &&
           nats --server "$srv" stream get SMOKE 1 2>/dev/null | grep -q "$msg"; then
          ok "message publié dans un flux JetStream puis relu"
        else ko "aller-retour JetStream"; fi
        nats --server "$srv" stream rm SMOKE -f >/dev/null 2>&1 || true
      else
        ok "JetStream actif (installer la CLI nats pour le test de publication : scripts/install-tools.sh nats)"
      fi
    else ko "JetStream désactivé"; fi
  else ko "NATS injoignable"; fi
else skip nats; fi

echo "Keycloak"
if running keycloak; then
  base="http://127.0.0.1:${KEYCLOAK_PORT:-18080}"
  if retry 300 curl -sf "$base/realms/avangard/.well-known/openid-configuration"; then
    jwt=$(curl -sf -d grant_type=client_credentials -d client_id=lc-engine -d "client_secret=${LC_ENGINE_SECRET:-lc-engine-dev-secret}" \
          "$base/realms/avangard/protocol/openid-connect/token" | jq -r '.access_token // empty')
    roles=$(python3 -I - "$jwt" <<'PY' 2>/dev/null
import base64, json, sys
payload = sys.argv[1].split(".")[1]
payload += "=" * (-len(payload) % 4)
print(json.dumps(json.loads(base64.urlsafe_b64decode(payload))["realm_access"]["roles"]))
PY
)
    if [ -n "$roles" ] && echo "$roles" | jq -e 'index("lc-engine")' >/dev/null; then
      ok "jeton OAuth2 du compte de service lc-engine obtenu, rôle lc-engine présent"
      if running opa; then
        opa_base="http://127.0.0.1:${OPA_PORT:-18181}"
        r=$(curl -sf -X POST -d "{\"input\":{\"roles\":$roles,\"service\":\"core-banking\"}}" "$opa_base/v1/data/avangard/access/allow" | jq -r .result)
        if [ "$r" = true ]; then ok "rôles du jeton Keycloak acceptés par la politique OPA (identité → autorisation)"
        else ko "OPA refuse les rôles du jeton Keycloak"; fi
      fi
    else ko "jeton Keycloak sans le rôle lc-engine"; fi
  else ko "royaume « avangard » non disponible après 5 minutes"; fi
else skip keycloak; fi

echo "Apicurio Registry"
if running apicurio; then
  base="http://127.0.0.1:${APICURIO_PORT:-18083}/apis/registry/v3"
  if retry 120 curl -sf "$base/system/info"; then
    schema='{"type":"object","properties":{"operation_id":{"type":"string"},"amount":{"type":"number"}},"required":["operation_id","amount"]}'
    body=$(jq -n --arg c "$schema" '{artifactId:"payment-created",artifactType:"JSON",firstVersion:{version:"1.0.0",content:{content:$c,contentType:"application/json"}}}')
    curl -sf -X POST -H 'Content-Type: application/json' -d "$body" "$base/groups/avangard/artifacts?ifExists=FIND_OR_CREATE_VERSION" >/dev/null || true
    if curl -sf "$base/groups/avangard/artifacts" | jq -e '.artifacts | map(.artifactId) | index("payment-created")' >/dev/null; then
      ok "schéma d'événement « payment-created » enregistré puis retrouvé"
    else ko "enregistrement d'un schéma"; fi
  else ko "Apicurio injoignable"; fi
else skip apicurio; fi

# ── Plan AVANGARD : données ─────────────────────────────────────────────────────────────────
echo "Neo4j"
if running neo4j; then
  base="http://127.0.0.1:${NEO4J_HTTP_PORT:-17474}"; auth="neo4j:${NEO4J_PASSWORD:-neo4j-dev-pass}"
  cypher() { curl -sf -u "$auth" -H 'Content-Type: application/json' -d "{\"statements\":[{\"statement\":\"$1\"}]}" "$base/db/neo4j/tx/commit"; }
  if retry 120 curl -sf "$base/"; then
    n=$(cypher "MERGE (a:Party {id:'smoke-a'})-[:PAYS {amount:100}]->(b:Party {id:'smoke-b'}) RETURN count(*)" | jq -r '.results[0].data[0].row[0]')
    p=$(cypher "MATCH (a:Party {id:'smoke-a'})-[r:PAYS]->(b:Party {id:'smoke-b'}) RETURN r.amount" | jq -r '.results[0].data[0].row[0]')
    cypher "MATCH (p:Party) WHERE p.id STARTS WITH 'smoke-' DETACH DELETE p" >/dev/null || true
    if [ "$n" = 1 ] && [ "$p" = 100 ]; then ok "graphe de paiements écrit puis interrogé (Cypher)"
    else ko "requête Cypher (n=$n, montant=$p)"; fi
  else ko "Neo4j injoignable"; fi
else skip neo4j; fi

echo "Qdrant"
if running qdrant; then
  base="http://127.0.0.1:${QDRANT_HTTP_PORT:-16333}"; j='Content-Type: application/json'
  if retry 40 curl -sf "$base/healthz"; then
    curl -sf -X DELETE "$base/collections/smoke" >/dev/null 2>&1 || true
    if curl -sf -X PUT -H "$j" -d '{"vectors":{"size":4,"distance":"Cosine"}}' "$base/collections/smoke" >/dev/null &&
       curl -sf -X PUT -H "$j" -d '{"points":[{"id":1,"vector":[0.9,0.1,0.1,0.1]},{"id":2,"vector":[0.1,0.9,0.1,0.1]}]}' "$base/collections/smoke/points?wait=true" >/dev/null &&
       [ "$(curl -sf -X POST -H "$j" -d '{"vector":[0.85,0.15,0.1,0.1],"limit":1}' "$base/collections/smoke/points/search" | jq -r '.result[0].id')" = 1 ]; then
      ok "recherche vectorielle : le plus proche voisin est le bon"
    else ko "recherche vectorielle"; fi
    curl -sf -X DELETE "$base/collections/smoke" >/dev/null 2>&1 || true
  else ko "Qdrant injoignable"; fi
else skip qdrant; fi

echo "PostGIS"
if running postgis; then
  if retry 60 dc exec -T postgis pg_isready -q -U postgres -d geo; then
    km=$(dc exec -T postgis psql -U postgres -d geo -Atq -c "CREATE EXTENSION IF NOT EXISTS postgis" -c "SELECT round(ST_Distance('SRID=4326;POINT(2.3522 48.8566)'::geography,'SRID=4326;POINT(-0.1276 51.5072)'::geography)/1000)" 2>/dev/null | tail -1)
    if [ "${km:-0}" -ge 340 ] && [ "${km:-0}" -le 347 ]; then ok "distance Paris–Londres calculée par PostGIS : ${km} km"
    else ko "calcul géospatial (obtenu : ${km:-rien})"; fi
  else ko "PostGIS injoignable"; fi
else skip postgis; fi

echo "ClickHouse"
if running clickhouse; then
  base="http://127.0.0.1:${CLICKHOUSE_HTTP_PORT:-18123}"; cu="avangard:${CLICKHOUSE_PASSWORD:-clickhouse-dev}"
  ch() { curl -sf -u "$cu" "$base/?database=avangard" --data-binary "$1"; }
  if retry 90 curl -sf "$base/ping"; then
    ch "DROP TABLE IF EXISTS smoke" >/dev/null || true
    if ch "CREATE TABLE smoke (d Date, amount Decimal(18,2)) ENGINE = MergeTree ORDER BY d" >/dev/null &&
       ch "INSERT INTO smoke VALUES ('2026-12-01', 100.50), ('2026-12-01', 99.50), ('2026-12-02', 50.00)" >/dev/null &&
       [ "$(ch 'SELECT sum(amount) FROM smoke')" = "250" ]; then
      ok "agrégation analytique : somme des montants = 250"
    else ko "requête ClickHouse"; fi
    ch "DROP TABLE IF EXISTS smoke" >/dev/null || true
  else ko "ClickHouse injoignable"; fi
else skip clickhouse; fi

# ── Plan AVANGARD : plateforme client ───────────────────────────────────────────────────────
echo "listmonk"
if running listmonk; then
  base="http://127.0.0.1:${LISTMONK_PORT:-19009}"
  if retry 120 curl -sf "$base/health"; then
    # v6 : l'API exige une session (ou un utilisateur d'API). On se connecte comme l'interface web.
    jar=$(mktemp)
    nonce=$(curl -sf -c "$jar" "$base/admin/login" | grep -oE 'name="nonce" value="[^"]+"' | head -1 | sed 's/.*value="//;s/"//')
    curl -s -b "$jar" -c "$jar" -o /dev/null -d "nonce=$nonce" -d next=/admin -d "username=${LISTMONK_ADMIN_USER:-admin}" \
         -d "password=${LISTMONK_ADMIN_PASSWORD:-listmonk-admin-dev}" "$base/admin/login"
    lid=$(curl -sf -b "$jar" -X POST -H 'Content-Type: application/json' -d "{\"name\":\"smoke-$(date +%s)\",\"type\":\"private\",\"optin\":\"single\"}" "$base/api/lists" | jq -r '.data.id // empty')
    if [ -n "$lid" ] && curl -sf -b "$jar" "$base/api/lists/$lid" | jq -e ".data.id == $lid" >/dev/null; then
      ok "connexion, création puis relecture d'une liste de diffusion (id $lid)"
    else ko "API listmonk"; fi
    [ -n "$lid" ] && curl -sf -b "$jar" -X DELETE "$base/api/lists/$lid" >/dev/null 2>&1 || true
    rm -f "$jar"
  else ko "listmonk injoignable"; fi
else skip listmonk; fi

echo "EspoCRM"
if running espocrm; then
  base="http://127.0.0.1:${ESPOCRM_PORT:-18085}"; eu="${ESPOCRM_ADMIN_USER:-admin}:${ESPOCRM_ADMIN_PASSWORD:-espocrm-admin-dev}"
  if retry 400 curl -sf -u "$eu" "$base/api/v1/App/user"; then
    id=$(curl -sf -u "$eu" -X POST -H 'Content-Type: application/json' -d '{"lastName":"Smoke Test"}' "$base/api/v1/Lead" | jq -r '.id // empty')
    if [ -n "$id" ] && [ "$(curl -sf -u "$eu" "$base/api/v1/Lead/$id" | jq -r .lastName)" = "Smoke Test" ]; then
      ok "prospect créé puis relu via l'API REST"
    else ko "API REST EspoCRM"; fi
    [ -n "$id" ] && curl -sf -u "$eu" -X DELETE "$base/api/v1/Lead/$id" >/dev/null 2>&1 || true
  else ko "EspoCRM non prêt après ~7 minutes"; fi
else skip espocrm; fi

echo "Matomo"
if running matomo; then
  base="http://127.0.0.1:${MATOMO_PORT:-18086}"
  if retry 120 curl -sfL -o /dev/null "$base/"; then
    page=$(curl -sfL "$base/") # variable plutôt que tube : grep -q fermerait le tube et pipefail y verrait une erreur
    if grep -qi matomo <<<"$page"; then
      ok "Matomo répond (assistant d'installation à terminer dans le navigateur au premier accès)"
    else ko "page Matomo inattendue"; fi
  else ko "Matomo injoignable"; fi
else skip matomo; fi

# ── Plan AVANGARD : communication, GENESIS ──────────────────────────────────────────────────
echo "Matrix (Synapse + Element)"
if running synapse; then
  base="http://127.0.0.1:${SYNAPSE_PORT:-18008}"; pw="${MATRIX_LAB_PASSWORD:-matrix-lab-dev}"
  if retry 120 curl -sf "$base/_matrix/client/versions"; then
    dc exec -T synapse register_new_matrix_user -c /data/homeserver.yaml -u lab-admin -p "$pw" -a http://localhost:8008 >/dev/null 2>&1 || true
    t=$(curl -sf -X POST -H 'Content-Type: application/json' \
        -d "{\"type\":\"m.login.password\",\"identifier\":{\"type\":\"m.id.user\",\"user\":\"lab-admin\"},\"password\":\"$pw\"}" \
        "$base/_matrix/client/v3/login" | jq -r '.access_token // empty')
    if [ -n "$t" ]; then ok "compte créé et connexion Matrix réussie"; else ko "connexion Matrix"; fi
  else ko "Synapse injoignable"; fi
else skip synapse; fi
if running element; then
  base="http://127.0.0.1:${ELEMENT_PORT:-18087}"
  if retry 30 curl -sf "$base/config.json"; then
    page=$(curl -sf "$base/")
    if grep -qi element <<<"$page"; then ok "Element Web sert l'interface et sa configuration"
    else ko "page Element inattendue"; fi
  else ko "Element Web injoignable"; fi
else skip element; fi

echo "Kubo (IPFS)"
if running kubo; then
  base="http://127.0.0.1:${KUBO_API_PORT:-15001}/api/v0"
  if retry 90 curl -sf -X POST "$base/id"; then
    content="avangard-$(date +%s)"
    cid=$(printf '%s' "$content" | curl -sf -X POST -F 'file=@-;filename=smoke.txt' "$base/add?pin=false" | jq -r '.Hash // empty')
    if [ -n "$cid" ] && [ "$(curl -sf -X POST "$base/cat?arg=$cid")" = "$content" ]; then
      ok "contenu ajouté puis relu par son identifiant : $cid"
    else ko "ajout/lecture IPFS"; fi
  else ko "Kubo injoignable"; fi
else skip kubo; fi

# ── Outils en ligne de commande (installés par scripts/install-tools.sh) ────────────────────
# Chacun fait une vraie opération, hors ligne ; ignoré s'il n'est pas installé.
tool_dir=$(mktemp -d)
trap 'rm -rf "$tool_dir"' EXIT
want_tool() { in_scope "$1" && command -v "$1" >/dev/null 2>&1; }
no_tool()   { [ -n "$ONLY" ] && ! in_scope "$1" && return 0; printf '  \033[33mSKIP\033[0m  %s (non installé : scripts/install-tools.sh %s)\n' "$1" "$1"; SKIP=$((SKIP+1)); }
echo "hello" > "$tool_dir/f.txt"

echo "restic"
if want_tool restic; then
  export RESTIC_PASSWORD=smoke
  if restic -q init -r "$tool_dir/restic" >/dev/null && restic -q -r "$tool_dir/restic" backup "$tool_dir/f.txt" >/dev/null &&
     restic -q -r "$tool_dir/restic" restore latest --target "$tool_dir/restic-out" >/dev/null &&
     [ "$(cat "$tool_dir/restic-out$tool_dir/f.txt")" = hello ]; then
    ok "sauvegarde chiffrée puis restauration identique"
  else ko "restic"; fi
else no_tool restic; fi

echo "BorgBackup"
if want_tool borg; then
  export BORG_UNKNOWN_UNENCRYPTED_REPO_ACCESS_IS_OK=yes BORG_RELOCATED_REPO_ACCESS_IS_OK=yes
  if borg init -e none "$tool_dir/borg" >/dev/null 2>&1 && borg create "$tool_dir/borg::a" "$tool_dir/f.txt" >/dev/null 2>&1 &&
     [ "$(borg extract --stdout "$tool_dir/borg::a" "${tool_dir#/}/f.txt" 2>/dev/null)" = hello ]; then
    ok "archive dédupliquée créée puis relue à l'identique"
  else ko "borg"; fi
else no_tool borg; fi

echo "cosign"
if want_tool cosign; then
  ( cd "$tool_dir" && export COSIGN_PASSWORD="" && cosign generate-key-pair >/dev/null 2>&1 &&
    echo "artefact-v1" > a.bin &&
    cosign sign-blob --key cosign.key --use-signing-config=false --tlog-upload=false --bundle a.bundle --yes a.bin >/dev/null 2>&1 &&
    cosign verify-blob --key cosign.pub --bundle a.bundle --insecure-ignore-tlog=true a.bin >/dev/null 2>&1 &&
    echo "falsifié" > a.bin && ! cosign verify-blob --key cosign.pub --bundle a.bundle --insecure-ignore-tlog=true a.bin >/dev/null 2>&1 )
  if [ $? -eq 0 ]; then ok "signature vérifiée, et un artefact modifié est rejeté (clé locale, sans journal de transparence)"
  else ko "cosign"; fi
else no_tool cosign; fi

echo "Kyverno (CLI)"
if want_tool kyverno; then
  pol=fabric/kyverno/avangard-baseline.yaml
  good=$(kyverno apply "$pol" --resource fabric/kyverno/tests/pod-conforme.yaml 2>&1 || true)
  bad=$(kyverno apply "$pol" --resource fabric/kyverno/tests/pod-non-conforme.yaml 2>&1 || true)
  if grep -q 'pass: 1, fail: 0' <<<"$good" && grep -q 'fail: 1' <<<"$bad"; then
    ok "Pod conforme accepté ; Pod sans propriétaire, en latest et privilégié refusé"
  else ko "politique Kyverno"; fi
else no_tool kyverno; fi

echo "SPIRE (serveur autonome)"
if want_tool spire-server; then
  sp="$tool_dir/spire"; mkdir -p "$sp/data"
  cat > "$sp/server.conf" <<EOF
server {
  bind_address = "127.0.0.1"
  bind_port = "${SPIRE_PORT:-18081}"
  trust_domain = "avangard.test"
  data_dir = "$sp/data"
  log_level = "ERROR"
  socket_path = "$sp/api.sock"
}
plugins {
  DataStore "sql" { plugin_data { database_type = "sqlite3" connection_string = "$sp/datastore.sqlite3" } }
  NodeAttestor "join_token" { plugin_data {} }
  KeyManager "memory" { plugin_data {} }
}
EOF
  spire-server run -config "$sp/server.conf" >"$sp/server.log" 2>&1 &
  spid=$!
  retry 30 spire-server healthcheck -socketPath "$sp/api.sock"
  if spire-server healthcheck -socketPath "$sp/api.sock" >/dev/null 2>&1 &&
     spire-server entry create -socketPath "$sp/api.sock" -spiffeID spiffe://avangard.test/phoenix/ledger \
        -parentID spiffe://avangard.test/node -selector unix:uid:1000 >/dev/null 2>&1 &&
     spire-server entry show -socketPath "$sp/api.sock" 2>/dev/null | grep -q 'spiffe://avangard.test/phoenix/ledger'; then
    ok "serveur SPIRE sain, identité spiffe://avangard.test/phoenix/ledger enregistrée puis relue"
  else ko "SPIRE"; fi
  kill "$spid" 2>/dev/null || true; wait "$spid" 2>/dev/null || true
else no_tool spire-server; fi

echo "OPA (CLI) : tests unitaires des politiques"
if want_tool opa; then
  if out=$(opa test fabric/opa 2>&1); then ok "politiques : $(grep -oE 'PASS: [0-9]+/[0-9]+' <<<"$out")"
  else ko "tests OPA"; echo "$out" | tail -5 | sed 's/^/        /'; fi
else no_tool opa; fi

echo "OpenBao (CLI)"
if want_tool bao && svc_up openbao; then
  export BAO_ADDR="http://127.0.0.1:${OPENBAO_PORT:-18200}" BAO_TOKEN="${OPENBAO_DEV_TOKEN:-avangard-dev-token}"
  v="cli-$(date +%s)"
  if bao kv put -mount=secret cli-smoke k="$v" >/dev/null 2>&1 && [ "$(bao kv get -field=k -mount=secret cli-smoke 2>/dev/null)" = "$v" ]; then
    ok "bao kv put puis get : secret relu"
  else ko "CLI bao"; fi
elif ! command -v bao >/dev/null 2>&1; then no_tool bao; fi

echo "k6 (charge)"
if want_tool k6 && svc_up opa; then
  if out=$(OPA_PORT="${OPA_PORT:-18181}" k6 run --quiet --no-usage-report scripts/testdata/k6-opa.js 2>&1); then
    ok "charge sur OPA : $(grep -oE 'http_reqs[^0-9]*[0-9]+' <<<"$out" | grep -oE '[0-9]+$') requêtes, seuils tenus (p95 $(grep -oE 'p\(95\)=[0-9.µm]+s?' <<<"$out" | head -1))"
  else ko "k6 : seuils non tenus"; echo "$out" | tail -8 | sed 's/^/        /'; fi
elif ! command -v k6 >/dev/null 2>&1; then no_tool k6; fi

echo "Locust (utilisateurs simulés)"
if want_tool locust && svc_up opa; then
  if out=$(locust -f scripts/testdata/locustfile.py --headless -u 20 -r 10 -t 6s --host "http://127.0.0.1:${OPA_PORT:-18181}" --only-summary 2>&1); then
    ok "charge sur OPA : $(awk '/Aggregated/ {print $2 " requêtes, " $3 " échecs"; exit}' <<<"$out")"
  else ko "locust : des requêtes échouent"; echo "$out" | tail -6 | sed 's/^/        /'; fi
elif ! command -v locust >/dev/null 2>&1; then
  [ -n "$ONLY" ] && ! in_scope locust || { printf '  \033[33mSKIP\033[0m  locust (non installé : uv tool install locust)\n'; SKIP=$((SKIP+1)); }
fi

echo "MLflow (suivi d'expériences)"
if want_tool mlflow; then
  ml="$tool_dir/mlflow"; mkdir -p "$ml"; mport="${MLFLOW_PORT:-15000}"
  MLFLOW_DISABLE_AGENT_HINT=1 mlflow server --host 127.0.0.1 --port "$mport" \
    --backend-store-uri "sqlite:///$ml/m.db" --default-artifact-root "$ml/art" >"$ml/server.log" 2>&1 &
  mpid=$!
  mb="http://127.0.0.1:$mport/api/2.0/mlflow"; mj='Content-Type: application/json'
  if retry 120 curl -sf "http://127.0.0.1:$mport/health"; then
    now=$(($(date +%s) * 1000))
    eid=$(curl -sf -X POST -H "$mj" -d "{\"name\":\"smoke-$now\"}" "$mb/experiments/create" | jq -r '.experiment_id // empty')
    rid=$(curl -sf -X POST -H "$mj" -d "{\"experiment_id\":\"$eid\",\"start_time\":$now}" "$mb/runs/create" | jq -r '.run.info.run_id // empty')
    curl -sf -X POST -H "$mj" -d "{\"run_id\":\"$rid\",\"key\":\"auc\",\"value\":0.93,\"timestamp\":$now,\"step\":0}" "$mb/runs/log-metric" >/dev/null || true
    if [ "$(curl -sf "$mb/runs/get?run_id=$rid" | jq -r '.run.data.metrics[0].value // empty')" = 0.93 ]; then
      ok "expérience, exécution et métrique (auc = 0,93) enregistrées puis relues"
    else ko "API MLflow"; fi
  else ko "MLflow ne démarre pas (voir $ml/server.log)"; fi
  kill "$mpid" 2>/dev/null || true; wait "$mpid" 2>/dev/null || true
elif ! command -v mlflow >/dev/null 2>&1; then
  [ -n "$ONLY" ] && ! in_scope mlflow || { printf '  \033[33mSKIP\033[0m  mlflow (non installé : uv tool install mlflow)\n'; SKIP=$((SKIP+1)); }
fi

echo "NATS (serveur)"
if want_tool nats-server; then ok "$(nats-server --version)"; else no_tool nats-server; fi

echo
echo "Résultat : $PASS OK, $FAIL échec(s), $SKIP ignoré(s)"
[ "$FAIL" -eq 0 ]
