#!/usr/bin/env bash
# Pilote la stack complémentaire (TigerBeetle, Temporal, Moov ACH/Wire/Watchman, Kafka, Besu).
# Fonctionne avec Docker ; si le démon Docker est arrêté, bascule sur Podman rootless
# (service d'API utilisateur temporaire, aucun droit root requis).
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

PROJECT=banking-addons
DEFAULT_PROFILES=(ledger workflow payments)
ALL_PROFILES=(ledger workflow payments messaging dlt compliance corebanking fabric data customer comms genesis)

# Mémoire à prévoir par profil, en Mio (garde-fou avant `up` ; FORCE=1 pour passer outre).
# Valeurs mesurées (docker stats, services au repos après leurs tests de fumée) avec ~20 % de marge ;
# ledger, workflow, payments, messaging, dlt et compliance : estimations antérieures. Voir le README.
declare -A PROFILE_MEM_MIB=(
  [ledger]=300 [workflow]=250 [payments]=200 [messaging]=700 [dlt]=900 [compliance]=3500
  [corebanking]=1300 [fabric]=1200 [data]=950 [customer]=650 [comms]=250 [genesis]=60
)

log() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mattention:\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31merreur:\033[0m %s\n' "$*" >&2; exit 1; }

RUNTIME=""
detect_runtime() {
  [ -n "$RUNTIME" ] && return 0
  command -v docker >/dev/null || die "CLI docker introuvable (installer docker-ce/docker.io + le plugin compose)"
  if docker info >/dev/null 2>&1; then RUNTIME=docker; return 0; fi
  command -v podman >/dev/null || die "démon Docker arrêté (sudo systemctl start docker) et Podman absent"
  local sock="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/podman/podman.sock"
  if [ ! -S "$sock" ]; then
    log "démon Docker arrêté : utilisation de Podman rootless ($sock)"
    mkdir -p "$(dirname "$sock")"
    nohup podman system service --time=900 "unix://$sock" >/dev/null 2>&1 &
    for _ in $(seq 1 40); do [ -S "$sock" ] && break; sleep 0.5; done
    [ -S "$sock" ] || die "le socket Podman n'a pas démarré"
  fi
  export DOCKER_HOST="unix://$sock"
  docker info >/dev/null 2>&1 || die "impossible de joindre Podman via $DOCKER_HOST"
  RUNTIME=podman
}

compose() { docker compose -p "$PROJECT" -f compose.yml "$@"; }

profile_flags() {
  PFLAGS=()
  local p
  for p in "$@"; do PFLAGS+=(--profile "$p"); done
}

mem_available_gib() { awk '/MemAvailable/ {printf "%.1f", $2/1048576}' /proc/meminfo; }

resolve_profiles() {
  if [ "$#" -eq 0 ]; then PROFILES=("${DEFAULT_PROFILES[@]}"); return; fi
  if [ "$1" = all ]; then PROFILES=("${ALL_PROFILES[@]}"); return; fi
  local p ok q
  PROFILES=()
  for p in "$@"; do
    ok=0
    for q in "${ALL_PROFILES[@]}"; do [ "$p" = "$q" ] && ok=1; done
    [ "$ok" -eq 1 ] || die "profil inconnu : $p (profils : ${ALL_PROFILES[*]} | all)"
    PROFILES+=("$p")
  done
}

cmd_up() {
  detect_runtime
  resolve_profiles "$@"
  log "runtime : $RUNTIME — profils : ${PROFILES[*]}"
  local avail need=0 p
  avail=$(mem_available_gib)
  for p in "${PROFILES[@]}"; do need=$((need + ${PROFILE_MEM_MIB[$p]:-0})); done
  log "mémoire : ~$((need / 1024)).$(( (need % 1024) * 10 / 1024 )) Gio à prévoir, ${avail} Gio disponibles"
  if awk -v a="$avail" -v n="$need" 'BEGIN { exit !(a * 1024 < n) }' && [ "${FORCE:-0}" != 1 ]; then
    die "RAM insuffisante pour ${PROFILES[*]} (voir ci-dessus). Démarrer moins de profils à la fois (./stack.sh down), libérer de la mémoire, ou relancer avec FORCE=1"
  fi
  if printf '%s\n' "${PROFILES[@]}" | grep -qx comms; then
    log "Synapse : génération de la configuration (sans effet si elle existe déjà)"
    compose --profile tools run --rm synapse-init >/dev/null
  fi
  if printf '%s\n' "${PROFILES[@]}" | grep -qx ledger && [ ! -f data/tigerbeetle/0_0.tigerbeetle ]; then
    log "TigerBeetle : création du fichier de données"
    mkdir -p data/tigerbeetle
    compose --profile tools run --rm tigerbeetle-format
  fi
  if printf '%s\n' "${PROFILES[@]}" | grep -qx dlt && [ ! -f data/besu/genesis.json ]; then
    log "Besu : génération de la genèse QBFT et de la clé du validateur"
    rm -rf data/besu && mkdir -p data/besu
    # Besu 26.x termine en erreur (« Output directory already exists ») alors que les fichiers sont bien écrits :
    # on ignore le code retour et on vérifie le résultat.
    compose --profile tools run --rm besu-init || true
    [ -f data/besu/network/genesis.json ] || die "Besu : genèse non générée (voir les journaux ci-dessus)"
    cp data/besu/network/genesis.json data/besu/genesis.json
    cp data/besu/network/keys/*/key data/besu/node.key
  fi
  profile_flags "${PROFILES[@]}"
  compose "${PFLAGS[@]}" up -d
  echo
  cmd_urls
}

cmd_down() {
  detect_runtime
  compose --profile all --profile tools down --remove-orphans
}

cmd_reset() {
  [ "${1:-}" = "--yes" ] || die "destructif : supprime volumes et données. Relancer avec : ./stack.sh reset --yes"
  detect_runtime
  compose --profile all --profile tools down -v --remove-orphans
  rm -rf data/tigerbeetle
  log "données supprimées"
}

cmd_status() {
  detect_runtime
  compose --profile all ps -a
}

cmd_logs() {
  detect_runtime
  compose --profile all logs --tail=100 -f "$@"
}

# Télécharge les images image par image, en rejouant les échecs réseau : sur une liaison lente ou
# instable, `compose pull` abandonne dès la première coupure. Les couches déjà reçues sont conservées.
cmd_pull() {
  detect_runtime
  resolve_profiles "$@"
  profile_flags "${PROFILES[@]}" tools
  local imgs=() img n=0 total attempt failed=()
  mapfile -t imgs < <(compose "${PFLAGS[@]}" config --images | sort -u)
  total=${#imgs[@]}
  for img in "${imgs[@]}"; do
    n=$((n + 1))
    if docker image inspect "$img" >/dev/null 2>&1; then
      log "[$n/$total] $img : déjà présente"
      continue
    fi
    log "[$n/$total] $img"
    attempt=0
    until docker pull -q "$img" >/dev/null; do
      attempt=$((attempt + 1))
      if [ "$attempt" -ge "${PULL_RETRIES:-40}" ]; then failed+=("$img"); warn "abandon après $attempt essais : $img"; break; fi
      warn "échec réseau (essai $attempt/${PULL_RETRIES:-40}) : nouvelle tentative dans 20 s"
      sleep 20
    done
  done
  [ "${#failed[@]}" -eq 0 ] || die "images non téléchargées : ${failed[*]}"
  log "toutes les images des profils ${PROFILES[*]} sont présentes"
}

cmd_py() {
  command -v python3 >/dev/null || die "python3 introuvable"
  [ -d .venv ] || python3 -m venv .venv
  .venv/bin/pip install --quiet --upgrade pip
  .venv/bin/pip install -r requirements.txt
  log "environnement Python prêt : source addons/.venv/bin/activate"
}

cmd_mt700() {
  command -v mvn >/dev/null || die "Maven introuvable (apt install maven) ; Java 21 requis"
  (cd trade-finance && mvn -q -B package)
  log "générateur MT700 prêt : trade-finance/target/mt700-cli.jar"
}

cmd_bootstrap() {
  [ -x .venv/bin/python ] || die "lancer d'abord ./stack.sh py"
  .venv/bin/python scripts/fineract_bootstrap.py
}

cmd_lc() {
  [ -x .venv/bin/python ] || die "lancer d'abord ./stack.sh py"
  [ -f trade-finance/target/mt700-cli.jar ] || die "lancer d'abord ./stack.sh mt700"
  .venv/bin/python scripts/lc_demo.py "$@"
}

cmd_test() {
  detect_runtime
  RUNTIME="$RUNTIME" ./scripts/smoke-test.sh "$@"
}

cmd_urls() {
  cat <<EOF
Services (127.0.0.1 uniquement) :
  TigerBeetle   tcp://127.0.0.1:${TIGERBEETLE_PORT:-3300}          (clients Python/Java/Go/Node/.NET/Rust)
  Temporal UI   http://127.0.0.1:${TEMPORAL_UI_PORT:-8233}          gRPC 127.0.0.1:${TEMPORAL_GRPC_PORT:-7233}
  Moov ACH      http://127.0.0.1:${MOOV_ACH_PORT:-8182}/files
  Moov Wire     http://127.0.0.1:${MOOV_WIRE_PORT:-8183}/files
  Watchman      http://127.0.0.1:${WATCHMAN_PORT:-8084}             (profil compliance)
  Kafka         127.0.0.1:9092                                      (profil messaging)
  Besu RPC      http://127.0.0.1:${BESU_RPC_PORT:-8546}             (profil dlt, chainId 1337)
  Fineract      http://127.0.0.1:${FINERACT_PORT:-8480}/fineract-provider   (profil corebanking)
  OpenBao       http://127.0.0.1:${OPENBAO_PORT:-18200}             (profil fabric, mode dev)
  OPA           http://127.0.0.1:${OPA_PORT:-18181}/v1/data         (profil fabric)
  NATS          nats://127.0.0.1:${NATS_PORT:-14222}                 monitoring :${NATS_MONITOR_PORT:-18222} (profil fabric)
  Keycloak      http://127.0.0.1:${KEYCLOAK_PORT:-18080}            royaume « avangard » (profil fabric)
  Apicurio      http://127.0.0.1:${APICURIO_PORT:-18083}            (profil fabric)
  Neo4j         http://127.0.0.1:${NEO4J_HTTP_PORT:-17474}          bolt :${NEO4J_BOLT_PORT:-17687} (profil data)
  Qdrant        http://127.0.0.1:${QDRANT_HTTP_PORT:-16333}         (profil data)
  PostGIS       postgres://127.0.0.1:${POSTGIS_PORT:-15433}/geo     (profil data)
  ClickHouse    http://127.0.0.1:${CLICKHOUSE_HTTP_PORT:-18123}     (profil data)
  listmonk      http://127.0.0.1:${LISTMONK_PORT:-19009}            (profil customer)
  EspoCRM       http://127.0.0.1:${ESPOCRM_PORT:-18085}             (profil customer)
  Matomo        http://127.0.0.1:${MATOMO_PORT:-18086}              (profil customer)
  Synapse       http://127.0.0.1:${SYNAPSE_PORT:-18008}             (profil comms)
  Element       http://127.0.0.1:${ELEMENT_PORT:-18087}             (profil comms)
  Kubo (IPFS)   http://127.0.0.1:${KUBO_API_PORT:-15001}/api/v0     passerelle :${KUBO_GATEWAY_PORT:-18088} (profil genesis)
EOF
}

usage() {
  cat <<EOF
Usage : ./stack.sh <commande> [options]

  up [profil…|all]   démarre (défaut : ${DEFAULT_PROFILES[*]})
  down               arrête tout (conserve les données)
  status             état des conteneurs
  logs [service]     journaux
  pull [profil…]     pré-télécharge les images (une par une, avec reprise sur coupure réseau)
  test               tests de fumée sur les services démarrés
  py                 crée .venv avec les bibliothèques Python des démos
  mt700              compile le générateur de messages SWIFT MT700 (Maven)
  bootstrap          prépare Fineract : produit, clients, comptes (idempotent)
  lc [scénario]      moteur de lettres de crédit sur Fineract + TigerBeetle + Temporal
  urls               adresses des services
  reset --yes        supprime conteneurs, volumes et données

Profils : ${ALL_PROFILES[*]}
EOF
}

main() {
  local c="${1:-help}"; shift || true
  case "$c" in
    up) cmd_up "$@" ;;
    down) cmd_down ;;
    reset) cmd_reset "$@" ;;
    status|ps) cmd_status ;;
    logs) cmd_logs "$@" ;;
    pull) cmd_pull "$@" ;;
    py) cmd_py ;;
    mt700) cmd_mt700 ;;
    bootstrap) cmd_bootstrap ;;
    lc) cmd_lc "$@" ;;
    test) cmd_test "$@" ;;
    urls) cmd_urls ;;
    help|-h|--help) usage ;;
    *) usage; exit 2 ;;
  esac
}
main "$@"
