#!/usr/bin/env bash
set -e

COMPOSE_FILE="docker-compose.yml"
INIT_SQL="init-fineract-db.sql"

echo "=== 1. Nettoyage forcé des conteneurs et volumes existants ==="
docker compose down -v 2>/dev/null || true
docker rm -f fineract-db fineract 2>/dev/null || true

echo "=== 2. Création du script d'initialisation MariaDB ==="
cat << 'SQL' > "$INIT_SQL"
CREATE DATABASE IF NOT EXISTS `fineract_tenants`;
CREATE DATABASE IF NOT EXISTS `fineract_default`;
SQL
echo "✔ Fichier $INIT_SQL généré."

echo "=== 3. Génération du docker-compose.yml ==="
cat << 'YAML' > "$COMPOSE_FILE"
version: '3.8'

services:
  fineract-db:
    image: mariadb:11.2
    container_name: fineract-db
    environment:
      MARIADB_ROOT_PASSWORD: root
    ports:
      - "3307:3306"
    volumes:
      - fineract_db_data:/var/lib/mysql
      - ./${INIT_SQL}:/docker-entrypoint-initdb.d/${INIT_SQL}
    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 5s
      timeout: 5s
      retries: 10

  fineract:
    image: apache/fineract:latest
    container_name: fineract
    depends_on:
      fineract-db:
        condition: service_healthy
    ports:
      - "8443:8443"
    environment:
      - FINERACT_DEFAULT_TENANT_DB_DRIVER=org.mariadb.jdbc.Driver
      - FINERACT_DEFAULT_TENANT_DB_HOST=fineract-db
      - FINERACT_DEFAULT_TENANT_DB_PORT=3306
      - FINERACT_DEFAULT_TENANT_DB_NAME=fineract_tenants
      - FINERACT_DEFAULT_TENANT_DB_UID=root
      - FINERACT_DEFAULT_TENANT_DB_PWD=root
      - FINERACT_DEFAULT_TENANT_DB_CONN_PARAMS=useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
      - FINERACT_DEFAULT_TENANT_DB_TIMEZONE=UTC

volumes:
  fineract_db_data:
YAML
echo "✔ Fichier $COMPOSE_FILE réécrit avec succès."

echo "=== 4. Redémarrage propre de la stack ==="
docker compose up -d

echo "=== 5. Suivi des logs Fineract ==="
docker compose logs -f fineract
