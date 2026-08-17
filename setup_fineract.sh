#!/bin/bash

# Arrêt de sécurité en cas d'erreur
set -e

echo "=== [1/4] Nettoyage des anciens conteneurs Fineract ==="
docker compose down --remove-orphans || true

echo "=== [2/4] Création du fichier docker-compose.yml optimisé pour MariaDB ==="
cat << 'EOF' > docker-compose.yml
services:
  fineract-db:
    image: mariadb:11.2
    container_name: fineract-db
    environment:
      MARIADB_ROOT_PASSWORD: root
      MARIADB_DATABASE: fineract_tenants
    ports:
      - "3307:3306"
    volumes:
      - fineract_db_data:/var/lib/mysql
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
      # Forçage du pilote JDBC MariaDB
      - FINERACT_NODE_DB_DRIVER=org.mariadb.jdbc.Driver
      - FINERACT_HIKARI_DRIVER_CLASS_NAME=org.mariadb.jdbc.Driver
      - FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://fineract-db:3306/fineract_tenants?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
      - FINERACT_HIKARI_USERNAME=root
      - FINERACT_HIKARI_PASSWORD=root

      # Configuration du Tenant par défaut
      - FINERACT_NODE_ID=1
      - FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
      - FINERACT_DEFAULT_TENANTDB_PORT=3306
      - FINERACT_DEFAULT_TENANTDB_NAME=fineract_default
      - FINERACT_DEFAULT_TENANTDB_UID=root
      - FINERACT_DEFAULT_TENANTDB_PWD=root
      - FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
      - FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC

volumes:
  fineract_db_data:
EOF

echo "=== [3/4] Lancement de la stack Docker (Base de données + Fineract) ==="
docker compose up -d

echo "=== [4/4] Affichage des logs de Fineract (Ctrl+C pour quitter les logs sans stopper l'app) ==="
docker compose logs -f fineract
