#!/usr/bin/env bash
set -uo pipefail

# ============================================================
# FINERACT FORENSIC AUDIT
# Read-only diagnostic
# ============================================================

ROOT="$(pwd)"
TS="$(date '+%Y%m%d_%H%M%S')"
REPORT_DIR="$ROOT/audit-fineract-$TS"

FINERACT_CONTAINER="fineract"
DB_CONTAINER="fineract-db"

mkdir -p "$REPORT_DIR"/{system,docker,network,database,logs,semantic,git,determinism}

REPORT="$REPORT_DIR/REPORT.md"

exec > >(tee -a "$REPORT") 2>&1

section() {
    echo
    echo "================================================================"
    echo "## $1"
    echo "================================================================"
}

run() {
    echo
    echo "\$ $*"
    "$@" 2>&1 || true
}

safe_env() {
    sed -E \
        -e 's/(PASSWORD|PWD|SECRET|TOKEN|KEY|PRIVATE_KEY|API_KEY)=.*/\1=***REDACTED***/g' \
        -e 's/(PASSWORD|PWD|SECRET|TOKEN|KEY|PRIVATE_KEY|API_KEY):[[:space:]]*.*/\1: ***REDACTED***/g'
}

echo "# FINERACT FORENSIC AUDIT"
echo
echo "Generated: $(date -Is)"
echo "Repository: $ROOT"
echo "Report: $REPORT_DIR"
echo

# ============================================================
# SYSTEM
# ============================================================

section "SYSTEM IDENTITY"

run hostnamectl
run uname -a
run cat /etc/os-release
run uptime
run date -Is

section "CPU / MEMORY / DISK"

run nproc
run free -h
run df -h "$ROOT"
run lsblk

section "SOFTWARE VERSIONS"

run docker --version
run docker compose version
run java -version
run git --version
run psql --version
run curl --version

# ============================================================
# PROJECT
# ============================================================

section "PROJECT STRUCTURE"

run git rev-parse --show-toplevel
run git rev-parse --short HEAD
run git status --short
run git branch --show-current

section "COMPOSE FILE"

if [[ -f docker-compose.yml ]]; then
    echo "--- docker-compose.yml ---"
    cat docker-compose.yml | safe_env
else
    echo "WARNING: docker-compose.yml not found"
fi

section "ALL COMPOSE FILES"

find . -maxdepth 2 -type f \
    \( -name 'docker-compose*.yml' -o -name 'compose*.yml' -o -name 'compose*.yaml' \) \
    -print 2>/dev/null | sort

# ============================================================
# DOCKER
# ============================================================

section "DOCKER CONTAINERS"

run docker ps -a --no-trunc

section "FINERACT CONTAINER INSPECT"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then

    docker inspect "$FINERACT_CONTAINER" \
        --format '
Name={{.Name}}
Image={{.Config.Image}}
ImageID={{.Image}}
Created={{.Created}}
Path={{.Path}}
Args={{json .Args}}
Entrypoint={{json .Config.Entrypoint}}
Cmd={{json .Config.Cmd}}
Status={{.State.Status}}
ExitCode={{.State.ExitCode}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}
' || true

else
    echo "FINERACT CONTAINER NOT FOUND"
fi

section "FINERACT ENVIRONMENT"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker inspect "$FINERACT_CONTAINER" \
        --format '{{range .Config.Env}}{{println .}}{{end}}' \
        | sort \
        | safe_env
fi

section "FINERACT FINERACT/HIKARI ENVIRONMENT"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker inspect "$FINERACT_CONTAINER" \
        --format '{{range .Config.Env}}{{println .}}{{end}}' \
        | grep -Ei 'FINERACT|HIKARI|TENANTDB|JDBC|DATASOURCE' \
        | sort \
        | safe_env
fi

section "FINERACT IMAGE"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then

    IMAGE_ID="$(docker inspect "$FINERACT_CONTAINER" \
        --format '{{.Image}}' 2>/dev/null || true)"

    echo "Image ID:"
    echo "$IMAGE_ID"

    run docker image inspect "$IMAGE_ID" \
        --format '
RepoTags={{json .RepoTags}}
RepoDigests={{json .RepoDigests}}
Created={{.Created}}
Architecture={{.Architecture}}
OS={{.Os}}
'

fi

section "DOCKER IMAGE HISTORY"

run docker history --no-trunc apache/fineract:latest

section "FINERACT MOUNTS"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker inspect "$FINERACT_CONTAINER" \
        --format '{{json .Mounts}}'
fi

section "FINERACT NETWORK"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker inspect "$FINERACT_CONTAINER" \
        --format '{{json .NetworkSettings.Networks}}'
fi

section "DATABASE CONTAINER"

if docker inspect "$DB_CONTAINER" >/dev/null 2>&1; then

    docker inspect "$DB_CONTAINER" \
        --format '
Name={{.Name}}
Image={{.Config.Image}}
ImageID={{.Image}}
Created={{.Created}}
Status={{.State.Status}}
ExitCode={{.State.ExitCode}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}
' || true

    echo
    echo "Database environment:"
    docker inspect "$DB_CONTAINER" \
        --format '{{range .Config.Env}}{{println .}}{{end}}' \
        | sort \
        | safe_env

    echo
    echo "Database networks:"
    docker inspect "$DB_CONTAINER" \
        --format '{{json .NetworkSettings.Networks}}'

else
    echo "DATABASE CONTAINER NOT FOUND"
fi

section "DOCKER NETWORKS"

run docker network ls

run docker network inspect fineract_default

section "DOCKER VOLUMES"

run docker volume ls

run docker volume inspect fineract_fineract_postgres_data

# ============================================================
# NETWORK
# ============================================================

section "HOST NETWORK INTERFACES"

run ip -br addr

section "HOST ROUTES"

run ip route

section "HOST ROUTE TO DATABASE PORT"

run ip route get 127.0.0.1

section "HOST LISTENING PORTS"

run ss -lntp

section "FINERACT DNS"

if docker exec "$FINERACT_CONTAINER" getent hosts "$DB_CONTAINER" >/dev/null 2>&1; then
    run docker exec "$FINERACT_CONTAINER" getent hosts "$DB_CONTAINER"
else
    echo "DNS lookup failed or container unavailable"
fi

section "DATABASE DNS"

run docker exec "$FINERACT_CONTAINER" getent hosts fineract-db

section "DATABASE TCP 5432"

if docker exec "$FINERACT_CONTAINER" sh -c \
    'command -v nc >/dev/null && nc -z -w 3 fineract-db 5432' \
    >/dev/null 2>&1; then

    echo "TCP fineract -> fineract-db:5432 = OK"

else

    echo "nc unavailable or TCP test failed"

    run docker exec "$FINERACT_CONTAINER" sh -c \
        'cat /dev/tcp/fineract-db/5432 >/dev/null 2>&1'

fi

section "DATABASE HEALTHCHECK"

run docker inspect "$DB_CONTAINER" \
    --format '{{json .State.Health}}'

# ============================================================
# DATABASE
# ============================================================

section "POSTGRES VERSION"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c 'SELECT version();'

section "DATABASE IDENTITY"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c 'SELECT current_database(), current_user, inet_server_addr(), inet_server_port();'

section "DATABASES"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d postgres \
    -c '\l'

section "DATABASE USERS"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d postgres \
    -c '\du'

section "DATABASE SCHEMAS"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c '\dn'

section "DATABASE TABLE COUNT"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c "
SELECT count(*)
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog','information_schema');
"

section "FLYWAY TABLES"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c "
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%flyway%'
   OR lower(table_name) LIKE '%schema_history%';
"

section "FINERACT TABLES"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c "
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%tenant%'
   OR lower(table_name) LIKE '%client%'
   OR lower(table_name) LIKE '%loan%'
   OR lower(table_name) LIKE '%user%'
ORDER BY table_schema, table_name;
"

section "POSTGRES CONNECTIONS"

run docker exec "$DB_CONTAINER" \
    psql -U postgres -d fineract_tenants \
    -c "
SELECT
    usename,
    application_name,
    client_addr,
    state,
    count(*)
FROM pg_stat_activity
GROUP BY usename, application_name, client_addr, state
ORDER BY usename, application_name;
"

# ============================================================
# LOGS
# ============================================================

section "FINERACT LOGS - LAST 500 LINES"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker logs --timestamps --tail 500 "$FINERACT_CONTAINER" 2>&1
fi

section "FINERACT DATABASE / JDBC ERRORS"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    docker logs "$FINERACT_CONTAINER" 2>&1 \
        | grep -Ei \
        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
        | tail -300
fi

section "POSTGRES LOGS - LAST 500 LINES"

run docker logs --timestamps --tail 500 "$DB_CONTAINER"

section "POSTGRES AUTHENTICATION ERRORS"

docker logs "$DB_CONTAINER" 2>&1 \
    | grep -Ei \
    'authentication|password|failed|FATAL|connection|root|postgres' \
    | tail -300 || true

# ============================================================
# STACK TRACE EXTRACTION
# ============================================================

section "STACK TRACE ANALYSIS"

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then

    docker logs "$FINERACT_CONTAINER" 2>&1 \
        | grep -Ei \
        'Exception|Caused by:|SQLException|PSQLException|Flyway|Liquibase|HikariPool|BeanCreationException|UnsatisfiedDependencyException|FATAL' \
        | tail -300

fi

# ============================================================
# SEMANTIC ANALYSIS
# ============================================================

section "SEMANTIC DATABASE CONFIGURATION SEARCH"

echo "Searching repository for database technologies and identities."

grep -RniE \
    --exclude-dir=.git \
    --exclude-dir=build \
    --exclude-dir=.gradle \
    --exclude='*.class' \
    --exclude='*.jar' \
    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
    . 2>/dev/null \
    | head -1000 || true

section "SEMANTIC ROOT USER SEARCH"

grep -RniE \
    --exclude-dir=.git \
    --exclude-dir=build \
    --exclude-dir=.gradle \
    --exclude='*.class' \
    --exclude='*.jar' \
    'username.?[:=].?root|UID.?[:=].?root|USERNAME.?[:=].?root|root@|user.?root|postgres' \
    . 2>/dev/null \
    | head -1000 || true

section "MARIADB LEGACY CONFIGURATION"

grep -RniE \
    --exclude-dir=.git \
    --exclude-dir=build \
    --exclude-dir=.gradle \
    'fineractmysql|jdbc:mariadb|org\.mariadb|MARIADB|mysql' \
    . 2>/dev/null \
    | head -1000 || true

section "POSTGRES CONFIGURATION"

grep -RniE \
    --exclude-dir=.git \
    --exclude-dir=build \
    --exclude-dir=.gradle \
    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
    . 2>/dev/null \
    | head -1000 || true

# ============================================================
# ENTRYPOINT / INTERNAL CONFIG
# ============================================================

section "FINERACT ENTRYPOINT FILES"

find . -type f \
    \( -name 'setenv.sh' \
    -o -name '*.properties' \
    -o -name '*.yml' \
    -o -name '*.yaml' \
    -o -name '*.conf' \
    -o -name '*.xml' \) \
    -print 2>/dev/null \
    | sort \
    | head -1000

section "SETENV FILES"

find . -type f -name 'setenv.sh' -print -exec sh -c '
    echo
    echo "===== $1 ====="
    sed -n "1,220p" "$1" | sed -E \
        "s/(PASSWORD|PWD|SECRET|TOKEN|KEY|PRIVATE_KEY|API_KEY)=.*/\1=***REDACTED***/g"
' _ {} \; 2>/dev/null

section "FINERACT IMAGE ENVIRONMENT"

run docker exec "$FINERACT_CONTAINER" sh -c \
    'env | sort | grep -Ei "FINERACT|HIKARI|TENANT|JDBC|DATABASE|DATASOURCE|SPRING"'

section "FINERACT PROCESS TREE"

run docker exec "$FINERACT_CONTAINER" ps aux

# ============================================================
# GIT / DETERMINISM
# ============================================================

section "GIT STATE"

run git status --short
run git branch -vv
run git log -1 --stat
run git rev-parse HEAD

section "GIT REMOTE"

run git remote -v

section "IMPORTANT FILE HASHES"

for f in \
    docker-compose.yml \
    docker-compose.yml.mariadb-backup \
    fineract-war/setenv.sh \
    settings.gradle \
    build.gradle \
    gradle.properties
do
    if [[ -f "$f" ]]; then
        sha256sum "$f"
    fi
done

section "COMPOSE NORMALIZED CONFIG HASH"

if docker compose config >/tmp/fineract-compose-normalized.$$ 2>/dev/null; then
    sha256sum /tmp/fineract-compose-normalized.$$
    rm -f /tmp/fineract-compose-normalized.$$
else
    echo "docker compose config FAILED"
fi

section "IMAGE DIGEST"

docker image inspect apache/fineract:latest \
    --format '{{json .RepoDigests}}' 2>/dev/null || true

section "DATABASE IMAGE DIGEST"

docker image inspect postgres:17 \
    --format '{{json .RepoDigests}}' 2>/dev/null || true

# ============================================================
# TIMELINE
# ============================================================

section "CONTAINER TIMELINE"

run docker inspect "$FINERACT_CONTAINER" \
    --format '
Created={{.Created}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}
'

run docker inspect "$DB_CONTAINER" \
    --format '
Created={{.Created}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}
'

section "DOCKER EVENTS - RECENT"

run docker events \
    --since 30m \
    --until 0s \
    --filter container="$FINERACT_CONTAINER"

# ============================================================
# ANOMALY DETECTION
# ============================================================

section "AUTOMATED ANOMALY DETECTION"

echo

echo "[A1] Checking container existence..."

if docker inspect "$FINERACT_CONTAINER" >/dev/null 2>&1; then
    echo "OK: fineract exists"
else
    echo "CRITICAL: fineract container missing"
fi

if docker inspect "$DB_CONTAINER" >/dev/null 2>&1; then
    echo "OK: fineract-db exists"
else
    echo "CRITICAL: fineract-db container missing"
fi

echo
echo "[A2] Checking database health..."

if docker exec "$DB_CONTAINER" pg_isready -U postgres -d fineract_tenants >/dev/null 2>&1; then
    echo "OK: PostgreSQL accepting connections"
else
    echo "CRITICAL: PostgreSQL not accepting connections"
fi

echo
echo "[A3] Checking Docker DNS..."

if docker exec "$FINERACT_CONTAINER" getent hosts fineract-db >/dev/null 2>&1; then
    echo "OK: fineract-db resolves from fineract"
else
    echo "CRITICAL: fineract cannot resolve fineract-db"
fi

echo
echo "[A4] Checking PostgreSQL driver configuration..."

docker inspect "$FINERACT_CONTAINER" \
    --format '{{range .Config.Env}}{{println .}}{{end}}' \
    | grep -Ei 'FINERACT_HIKARI_DRIVER|FINERACT_HIKARI_JDBC_URL' \
    | safe_env || true

echo
echo "[A5] Detecting legacy MariaDB configuration..."

MARIADB_COUNT="$(
    grep -RilE \
        --exclude-dir=.git \
        --exclude-dir=build \
        --exclude-dir=.gradle \
        'jdbc:mariadb|fineractmysql|org\.mariadb' \
        . 2>/dev/null | wc -l
)"

echo "Repository files containing MariaDB configuration: $MARIADB_COUNT"

echo
echo "[A6] Detecting root references..."

ROOT_COUNT="$(
    grep -RniE \
        --exclude-dir=.git \
        --exclude-dir=build \
        --exclude-dir=.gradle \
        'username.?[:=].?root|UID.?[:=].?root|USERNAME.?[:=].?root' \
        . 2>/dev/null | wc -l
)"

echo "Potential root-user configuration references: $ROOT_COUNT"

echo
echo "[A7] Checking current Git cleanliness..."

if git diff --quiet && git diff --cached --quiet; then
    echo "OK: working tree clean"
else
    echo "WARNING: working tree contains modifications"
fi

echo
echo "[A8] Checking deterministic image identity..."

docker image inspect apache/fineract:latest \
    --format 'Fineract image ID={{.Id}} Created={{.Created}} Digests={{json .RepoDigests}}' \
    2>/dev/null || true

echo
echo "[A9] Checking current Fineract database authentication failures..."

docker logs "$DB_CONTAINER" 2>&1 \
    | grep -Ei 'password authentication failed|authentication failed' \
    | tail -20 || echo "No recent authentication failure found."

# ============================================================
# FINAL CLASSIFICATION
# ============================================================

section "PRELIMINARY CLASSIFICATION"

echo "
This audit deliberately does NOT choose a remediation.

The investigation should classify the problem into one or more layers:

L1 = Host
L2 = Docker
L3 = Docker networking / DNS
L4 = PostgreSQL availability
L5 = PostgreSQL authentication
L6 = Fineract environment injection
L7 = Fineract configuration precedence
L8 = Fineract image / entrypoint behavior
L9 = Legacy MariaDB/MySQL configuration collision
L10 = Database schema / migration state
L11 = Application startup / Spring / Hikari
L12 = Repository inconsistency
L13 = Non-deterministic image/configuration state

Decision rule:

DO NOT remove Docker merely because Docker is involved.

If L2-L5 are healthy while L6-L9 are inconsistent,
the problem is most likely configuration precedence or
Fineract image/runtime behavior.

If Docker networking and PostgreSQL are healthy but Fineract
still authenticates as root, investigate configuration precedence,
entrypoint scripts, application defaults and image version.

Only consider abandoning Docker if the same application/runtime
configuration works reproducibly outside Docker and Docker itself
is demonstrated to be the source of the fault.
"

echo
echo "================================================================"
echo "AUDIT COMPLETE"
echo "================================================================"
echo
echo "Report directory:"
echo "$REPORT_DIR"
echo
echo "Main report:"
echo "$REPORT"
echo
