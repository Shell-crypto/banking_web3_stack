#!/usr/bin/env bash
set -e

COMPOSE_FILE="docker-compose.yml"
INIT_SQL="init-fineract-db.sql"

echo "=== 1. Création du script d'initialisation MariaDB ($INIT_SQL) ==="
cat << 'SQL' > "$INIT_SQL"
CREATE DATABASE IF NOT EXISTS fineract_tenants;
CREATE DATABASE IF NOT EXISTS fineract_default;
GRANT ALL PRIVILEGES ON fineract_tenants.* TO 'root'@'%';
GRANT ALL PRIVILEGES ON fineract_default.* TO 'root'@'%';
FLUSH PRIVILEGES;
SQL
echo "✔ Fichier $INIT_SQL généré."

echo "=== 2. Génération du docker-compose.yml configuré ==="
cat << 'YAML' > "$COMPOSE_FILE"
services:
  fineract-db:
    image: mariadb:10.11
    container_name: fineract-db
    restart: always
    environment:
      - MARIADB_ROOT_PASSWORD=12345678
      - MARIADB_DATABASE=fineract_tenants
    ports:
      - "3306:3306"
    volumes:
      - fineract_db_data:/var/lib/mysql
      - ./init-fineract-db.sql:/docker-entrypoint-initdb.d/init.sql:ro
    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 5s
      timeout: 5s
      retries: 10

  fineract:
    image: apache/fineract:latest
    container_name: fineract
    restart: always
    depends_on:
      fineract-db:
        condition: service_healthy
    ports:
      - "8443:8443"
    environment:
      - FINERACT_HIKARI_DRIVER_CLASS_NAME=org.mariadb.jdbc.Driver
      - FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://fineract-db:3306/fineract_tenants?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
      - FINERACT_HIKARI_USERNAME=root
      - FINERACT_HIKARI_PASSWORD=12345678
      - SPRING_PROFILES_ACTIVE=basicauth

volumes:
  fineract_db_data:
YAML
echo "✔ Fichier $COMPOSE_FILE réécrit avec succès."

echo "=== 3. Nettoyage et réinitialisation des conteneurs ==="
docker compose down -v

echo "=== 4. Lancement de la stack Fineract ==="
docker compose up -d

echo "=== 5. Suivi des logs Fineract ==="
docker compose logs -f fineract
