#!/usr/bin/env bash
# Fineract Forensic Audit
# READ-ONLY by design: no docker/container/configuration/database mutation.
# Produces Markdown + JSON reports under ./fineract-forensic-audit-YYYYMMDD-HHMMSS/
#
# Usage:
#   chmod +x fineract-forensic-audit.sh
#   ./fineract-forensic-audit.sh
#
# Optional:
#   FINERACT_DIR=/path/to/fineract ./fineract-forensic-audit.sh

set -u
set -o pipefail

TS="$(date +%Y%m%d-%H%M%S)"
FINERACT_DIR="${FINERACT_DIR:-$PWD}"
OUT="${OUT:-$FINERACT_DIR/fineract-forensic-audit-$TS}"
mkdir -p "$OUT"/{raw,config,network,docker,postgres,logs,semantic,determinism}

REPORT="$OUT/report.md"
JSON="$OUT/report.json"
WARN="$OUT/warnings.txt"

: > "$REPORT"
: > "$WARN"

have() { command -v "$1" >/dev/null 2>&1; }
safe() {
  # Run a command without aborting the audit.
  "$@" 2>&1 || true
}
section() {
  printf '\n## %s\n\n' "$1" >> "$REPORT"
}
kv() {
  printf -- '- **%s:** `%s`\n' "$1" "$2" >> "$REPORT"
}
redact() {
  sed -E \
    -e 's/(PASSWORD|PASS|PWD|SECRET|TOKEN|API[_-]?KEY|PRIVATE[_-]?KEY)([=:][^[:space:]]*)/\1=***REDACTED***/Ig' \
    -e 's/(password|passwd|pwd)=([^&[:space:]]+)/\1=***REDACTED***/Ig'
}
run_capture() {
  local name="$1"; shift
  safe "$@" | redact > "$OUT/raw/$name.txt"
}
hash_file() {
  local f="$1"
  if [ -f "$f" ]; then
    sha256sum "$f"
  fi
}
json_escape() {
  python3 - "$1" <<'PY'
import json,sys
print(json.dumps(sys.argv[1]))
PY
}

echo "# Fineract Forensic Audit" > "$REPORT"
echo "" >> "$REPORT"
echo "**Timestamp:** $(date --iso-8601=seconds)" >> "$REPORT"
echo "**Host:** $(hostname)" >> "$REPORT"
echo "**Fineract directory:** \`$FINERACT_DIR\`" >> "$REPORT"
echo "" >> "$REPORT"

# ---------------------------------------------------------------------------
# 1. Host / runtime
# ---------------------------------------------------------------------------
section "1. Host and runtime"
run_capture host_uname uname -a
run_capture host_os bash -c 'cat /etc/os-release 2>/dev/null'
run_capture host_cpu bash -c 'nproc; lscpu 2>/dev/null | head -40'
run_capture host_memory free -h
run_capture host_disk df -h "$FINERACT_DIR"

for c in java javac gradle ./gradlew docker docker-compose psql pg_isready ss ip nft curl jq sha256sum; do
  if have "$c" || [ "$c" = "./gradlew" ] && [ -x "$FINERACT_DIR/gradlew" ]; then
    printf '%-18s %s\n' "$c" "$(safe bash -c "command -v '$c' 2>/dev/null || true; '$c' --version 2>/dev/null | head -1 || true")"
  fi
done > "$OUT/raw/tool-versions.txt"

# ---------------------------------------------------------------------------
# 2. Repository topology / git state
# ---------------------------------------------------------------------------
section "2. Repository and Git state"
if [ -d "$FINERACT_DIR/.git" ]; then
  run_capture git_status git -C "$FINERACT_DIR" status --short --branch
  run_capture git_log git -C "$FINERACT_DIR" log -10 --oneline --decorate
  run_capture git_remote git -C "$FINERACT_DIR" remote -v
  run_capture git_diffstat git -C "$FINERACT_DIR" diff --stat
  kv "Git branch/status" "$(head -1 "$OUT/raw/git_status.txt" 2>/dev/null)"
else
  echo "No .git directory detected." >> "$REPORT"
fi

run_capture tree_top bash -c "cd '$FINERACT_DIR' && find . -maxdepth 2 -type f | sort | head -300"

# ---------------------------------------------------------------------------
# 3. Configuration inventory + precedence
# ---------------------------------------------------------------------------
section "3. Configuration inventory and precedence"

CFG_PATTERNS=(
  "docker-compose*.yml" "docker-compose*.yaml"
  ".env" ".env.*"
  "fineract-war/setenv.sh"
  "fineract-war/src/main/resources/application.properties"
  "fineract-war/src/main/resources/application.yml"
  "fineract-war/src/main/resources/application.yaml"
  "*/src/main/resources/application.properties"
  "*/src/main/resources/application.yml"
  "*/src/main/resources/application.yaml"
  "kubernetes/*.yml" "kubernetes/*.yaml"
)

{
  cd "$FINERACT_DIR"
  for p in "${CFG_PATTERNS[@]}"; do
    find . -path "./.git" -prune -o -type f -path "./$p" -print 2>/dev/null
  done
} | sort -u > "$OUT/config/config-files.txt"

while IFS= read -r f; do
  [ -f "$FINERACT_DIR/${f#./}" ] || continue
  {
    echo "===== $f ====="
    cat "$FINERACT_DIR/${f#./}"
    echo
  } | redact >> "$OUT/config/all-config-redacted.txt"
done < "$OUT/config/config-files.txt"

# Extract relevant configuration terms.
grep -RniE \
  --exclude-dir=.git \
  --exclude-dir=build \
  --exclude-dir=.gradle \
  --exclude='*.class' \
  --exclude='*.jar' \
  'FINERACT_|HIKARI|JDBC|DATASOURCE|SPRING_DATASOURCE|POSTGRES|MARIADB|MYSQL|TENANTDB|ROOT' \
  "$FINERACT_DIR" 2>/dev/null | redact > "$OUT/semantic/config-references.txt" || true

# ---------------------------------------------------------------------------
# 4. Docker topology and lifecycle
# ---------------------------------------------------------------------------
section "4. Docker topology"

if have docker; then
  run_capture docker_version docker version
  run_capture docker_info docker info
  run_capture docker_ps docker ps -a --no-trunc
  run_capture docker_images docker images --digests
  run_capture docker_networks docker network ls
  run_capture docker_volumes docker volume ls

  FINERACT_CONTAINERS="$(docker ps -a --format '{{.Names}}' 2>/dev/null | grep -E 'fineract|postgres|mariadb|mysql' || true)"
  if [ -n "$FINERACT_CONTAINERS" ]; then
    while IFS= read -r c; do
      [ -z "$c" ] && continue
      safe docker inspect "$c" | redact > "$OUT/docker/inspect-$c.json"
      safe docker logs --timestamps --tail 5000 "$c" | redact > "$OUT/logs/docker-$c.log"
      safe docker events --since 2h --until now --filter "container=$c" > "$OUT/docker/events-$c.txt"
    done <<< "$FINERACT_CONTAINERS"
  fi

  # Compose configuration as Docker actually resolves it.
  if [ -f "$FINERACT_DIR/docker-compose.yml" ] || [ -f "$FINERACT_DIR/docker-compose.yaml" ]; then
    (
      cd "$FINERACT_DIR"
      docker compose config
    ) 2>&1 | redact > "$OUT/config/docker-compose-resolved.yml" || true
  fi

  # Network inspect for every Fineract-related network.
  docker network ls --format '{{.ID}} {{.Name}}' 2>/dev/null |
  while read -r id name; do
    if echo "$name" | grep -qi fineract; then
      safe docker network inspect "$name" | redact > "$OUT/network/docker-network-$name.json"
    fi
  done
else
  echo "Docker unavailable." >> "$WARN"
fi

# ---------------------------------------------------------------------------
# 5. Runtime environment (redacted)
# ---------------------------------------------------------------------------
section "5. Runtime environment"

env | sort | redact > "$OUT/config/host-environment-redacted.txt"

if have docker; then
  for f in "$OUT"/docker/inspect-*.json; do
    [ -e "$f" ] || continue
    basename "$f" >> "$OUT/config/inspected-containers.txt"
    grep -niE 'FINERACT_|HIKARI|JDBC|DATASOURCE|POSTGRES|MARIADB|MYSQL|TENANTDB|ROOT|NETWORK' "$f" \
      | redact >> "$OUT/semantic/container-config-references.txt" || true
  done
fi

# ---------------------------------------------------------------------------
# 6. Network / DNS / routes
# ---------------------------------------------------------------------------
section "6. Network, DNS and routes"

run_capture network_interfaces ip addr
run_capture network_routes ip route
run_capture network_rules ip rule
run_capture sockets ss -lntup
run_capture resolv_conf cat /etc/resolv.conf
run_capture hosts cat /etc/hosts

if have docker; then
  for c in $(docker ps -a --format '{{.Names}}' 2>/dev/null | grep -E 'fineract|postgres|mariadb|mysql' || true); do
    {
      echo "===== $c ====="
      docker exec "$c" sh -c 'hostname; cat /etc/hosts 2>/dev/null; echo "--- resolv.conf"; cat /etc/resolv.conf 2>/dev/null; echo "--- routes"; ip route 2>/dev/null || true'
    } 2>&1 | redact > "$OUT/network/container-$c-network.txt"
  done

  # Deterministic DNS checks from each running Fineract container.
  for c in $(docker ps --format '{{.Names}}' 2>/dev/null | grep -E 'fineract' || true); do
    {
      echo "===== DNS FROM $c ====="
      for host in fineract-db postgres fineractmysql fineractmysql-db; do
        echo "--- $host"
        docker exec "$c" sh -c "getent hosts '$host' 2>/dev/null || true; command -v nslookup >/dev/null 2>&1 && nslookup '$host' 2>/dev/null || true"
      done
    } 2>&1 | redact > "$OUT/network/dns-from-$c.txt"
  done
fi

# ---------------------------------------------------------------------------
# 7. PostgreSQL audit
# ---------------------------------------------------------------------------
section "7. PostgreSQL state and authentication"

if have psql; then
  if have pg_isready; then
    run_capture pg_isready_local pg_isready -h 127.0.0.1 -p 5432
  fi
  run_capture psql_local_roles psql -h 127.0.0.1 -p 5432 -U postgres -d postgres -c '\du'
  run_capture psql_local_dbs psql -h 127.0.0.1 -p 5432 -U postgres -d postgres -c '\l'
fi

if have docker; then
  for c in $(docker ps --format '{{.Names}}' 2>/dev/null | grep -E 'fineract-db|postgres|mariadb|mysql' || true); do
    {
      echo "===== $c ====="
      docker exec "$c" sh -c 'command -v psql >/dev/null 2>&1 && psql -U postgres -d postgres -c "\l" || true'
      docker exec "$c" sh -c 'command -v psql >/dev/null 2>&1 && psql -U postgres -d postgres -c "\du" || true'
      docker exec "$c" sh -c 'command -v psql >/dev/null 2>&1 && psql -U postgres -d postgres -c "SHOW listen_addresses; SHOW port;" || true'
    } 2>&1 | redact > "$OUT/postgres/$c-state.txt"
    safe docker logs --since 6h "$c" | grep -Ei 'fatal|authentication|password|connection|database|role|hikari|jdbc' | redact \
      > "$OUT/postgres/$c-auth-and-db-errors.log" || true
  done
fi

# ---------------------------------------------------------------------------
# 8. Fineract logs / traces
# ---------------------------------------------------------------------------
section "8. Fineract logs and traces"

find "$FINERACT_DIR" \
  -path "$FINERACT_DIR/.git" -prune -o \
  -type f \( -name '*.log' -o -name '*.out' -o -name '*.trace' \) -print 2>/dev/null |
  sort > "$OUT/logs/log-files.txt"

while IFS= read -r f; do
  grep -niE 'ERROR|FATAL|Exception|Caused by|Hikari|JDBC|datasource|connection|authentication|password|timeout|refused|unknown host|could not' \
    "$f" 2>/dev/null | redact >> "$OUT/logs/application-errors.txt" || true
done < "$OUT/logs/log-files.txt"

# If a running process exists, capture command line and open files (read-only).
pgrep -af 'fineract|tomcat|java' > "$OUT/raw/java-processes.txt" 2>/dev/null || true
if have jps; then safe jps -lv > "$OUT/raw/jps.txt"; fi

# ---------------------------------------------------------------------------
# 9. Semantic conflict detector
# ---------------------------------------------------------------------------
section "9. Semantic conflict detector"

{
  echo "=== JDBC / HIKARI / DATABASE references ==="
  grep -RniE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle \
    'FINERACT_HIKARI_|HIKARI|jdbc:(postgresql|mariadb|mysql)|SPRING_DATASOURCE|DATABASE_(URL|HOST|PORT|USER|USERNAME|PASSWORD)|TENANTDB' \
    "$FINERACT_DIR" 2>/dev/null | redact || true

  echo
  echo "=== Legacy engine references ==="
  echo "-- MariaDB --"
  grep -RniE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle \
    'mariadb|fineractmysql|org\.mariadb' "$FINERACT_DIR" 2>/dev/null | redact || true
  echo "-- MySQL --"
  grep -RniE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle \
    'mysql|com\.mysql' "$FINERACT_DIR" 2>/dev/null | redact || true
  echo "-- PostgreSQL --"
  grep -RniE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle \
    'postgresql|org\.postgresql|fineract-db' "$FINERACT_DIR" 2>/dev/null | redact || true

  echo
  echo "=== Root references ==="
  grep -RniE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle \
    '(^|[^A-Za-z])root([^A-Za-z]|$)' "$FINERACT_DIR" 2>/dev/null | redact | head -1000 || true
} > "$OUT/semantic/conflict-report.txt"

# Count signals.
MARIADB_COUNT="$(grep -RoiE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle 'mariadb|fineractmysql|org\.mariadb' "$FINERACT_DIR" 2>/dev/null | wc -l | tr -d ' ')"
POSTGRES_COUNT="$(grep -RoiE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle 'postgresql|org\.postgresql|fineract-db' "$FINERACT_DIR" 2>/dev/null | wc -l | tr -d ' ')"
HIKARI_COUNT="$(grep -RoiE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle 'HIKARI|FINERACT_HIKARI_' "$FINERACT_DIR" 2>/dev/null | wc -l | tr -d ' ')"
ROOT_COUNT="$(grep -RoiE --exclude-dir=.git --exclude-dir=build --exclude-dir=.gradle '(^|[^A-Za-z])root([^A-Za-z]|$)' "$FINERACT_DIR" 2>/dev/null | wc -l | tr -d ' ')"

kv "MariaDB/MySQL-related references" "$MARIADB_COUNT"
kv "PostgreSQL-related references" "$POSTGRES_COUNT"
kv "Hikari-related references" "$HIKARI_COUNT"
kv "root-related references" "$ROOT_COUNT"

# ---------------------------------------------------------------------------
# 10. Determinism / reproducibility
# ---------------------------------------------------------------------------
section "10. Determinism and reproducibility"

{
  echo "=== Configuration SHA256 ==="
  while IFS= read -r f; do
    [ -z "$f" ] && continue
    p="$FINERACT_DIR/${f#./}"
    [ -f "$p" ] && sha256sum "$p"
  done < "$OUT/config/config-files.txt"

  echo
  echo "=== Compose resolved SHA256 ==="
  [ -f "$OUT/config/docker-compose-resolved.yml" ] && sha256sum "$OUT/config/docker-compose-resolved.yml"

  echo
  echo "=== Git ==="
  if [ -d "$FINERACT_DIR/.git" ]; then
    git -C "$FINERACT_DIR" rev-parse HEAD 2>/dev/null || true
    git -C "$FINERACT_DIR" status --porcelain=v1 2>/dev/null || true
  fi

  echo
  echo "=== Docker image digests ==="
  if have docker; then
    docker images --digests 2>/dev/null | grep -Ei 'fineract|postgres|mariadb|mysql' || true
  fi
} > "$OUT/determinism/fingerprints.txt"

# Repeat selected observations to detect unstable state.
{
  echo "=== repeated DNS observations ==="
  for i in 1 2 3; do
    date --iso-8601=seconds
    if have docker; then
      for c in $(docker ps --format '{{.Names}}' 2>/dev/null | grep -E 'fineract' || true); do
        docker exec "$c" sh -c 'getent hosts fineract-db 2>/dev/null || true'
      done
    fi
    sleep 1
  done

  echo
  echo "=== repeated TCP observations ==="
  for i in 1 2 3; do
    date --iso-8601=seconds
    if have docker; then
      for c in $(docker ps --format '{{.Names}}' 2>/dev/null | grep -E 'fineract' || true); do
        docker exec "$c" sh -c 'command -v nc >/dev/null 2>&1 && nc -vz -w2 fineract-db 5432 2>&1 || true'
      done
    fi
    sleep 1
  done
} > "$OUT/determinism/repeated-observations.txt"

# ---------------------------------------------------------------------------
# 11. Evidence-based preliminary classification
# ---------------------------------------------------------------------------
section "11. Preliminary classification"

{
  echo "The script does not change configuration. The following are signals, not final proof."
  echo
  if [ "$MARIADB_COUNT" -gt 0 ]; then
    echo "- **LEGACY_DB_SIGNAL:** MariaDB/MySQL references remain in the repository."
  fi
  if [ "$POSTGRES_COUNT" -gt 0 ]; then
    echo "- **POSTGRES_SIGNAL:** PostgreSQL configuration/references are present."
  fi
  if [ "$HIKARI_COUNT" -gt 0 ]; then
    echo "- **HIKARI_SIGNAL:** Hikari/Fineract Hikari configuration is present."
  fi

  if [ "$MARIADB_COUNT" -gt 0 ] && [ "$POSTGRES_COUNT" -gt 0 ]; then
    echo "- **CONFIG_DIVERGENCE:** Multiple database-engine references coexist. Investigate precedence before changing anything."
  fi

  if grep -RqiE 'FATAL: password authentication failed|authentication failed' "$OUT/postgres" "$OUT/logs" 2>/dev/null; then
    echo "- **DB_AUTH_FAILURE:** Authentication failure evidence detected in collected logs."
  fi

  if grep -RqiE 'fineract-db.*(not found|unknown)|Name or service not known|Could not resolve|Temporary failure in name resolution' "$OUT/network" "$OUT/logs" 2>/dev/null; then
    echo "- **DNS_FAILURE:** Evidence of database hostname resolution failure detected."
  fi

  if grep -RqiE 'Connection refused|connect.*refused' "$OUT/network" "$OUT/logs" 2>/dev/null; then
    echo "- **TCP_FAILURE:** Evidence of refused TCP connections detected."
  fi

  echo
  echo "Decision gate:"
  echo "1. Do not uninstall Docker yet."
  echo "2. Resolve configuration precedence."
  echo "3. Compare container DNS/TCP with host TCP."
  echo "4. Compare Fineract Docker vs native JVM using identical database credentials."
  echo "5. Only then classify Docker as causal or incidental."
} >> "$REPORT"

# ---------------------------------------------------------------------------
# 12. JSON summary
# ---------------------------------------------------------------------------
python3 - "$JSON" "$TS" "$FINERACT_DIR" "$OUT" "$MARIADB_COUNT" "$POSTGRES_COUNT" "$HIKARI_COUNT" "$ROOT_COUNT" <<'PY'
import json,sys,os,platform
out,ts,root,audit,maria,pg,hikari,rootc=sys.argv[1:]
data={
  "audit":{"timestamp":ts,"directory":root,"output":audit},
  "host":{"hostname":platform.node(),"system":platform.system(),"release":platform.release(),"machine":platform.machine()},
  "signals":{
    "mariadb_mysql_references":int(maria),
    "postgresql_references":int(pg),
    "hikari_references":int(hikari),
    "root_references":int(rootc)
  },
  "policy":{
    "mutation":False,
    "docker_uninstall":False,
    "configuration_changes":False,
    "final_cause_not_declared":True
  }
}
json.dump(data,open(out,"w"),indent=2)
PY

# ---------------------------------------------------------------------------
# 13. Final console summary
# ---------------------------------------------------------------------------
cat <<EOF

============================================================
 FINERACT FORENSIC AUDIT COMPLETE
============================================================

Output:
  $OUT

Main report:
  $REPORT

JSON:
  $JSON

Important:
  - READ-ONLY audit
  - No Docker removal
  - No container restart
  - No database modification
  - No configuration modification
  - Credentials are redacted in collected text

Signals:
  MariaDB/MySQL refs : $MARIADB_COUNT
  PostgreSQL refs    : $POSTGRES_COUNT
  Hikari refs        : $HIKARI_COUNT
  root refs          : $ROOT_COUNT

Next step:
  Send me the generated report.md and/or report.json.
  We will classify the root cause before applying a fix.
============================================================
EOF
