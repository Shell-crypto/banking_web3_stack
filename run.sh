#!/bin/bash
set -e

echo "=== [1/3] Nettoyage complet ==="
docker compose down -v --remove-orphans || true

echo "=== [2/3] Création du docker-compose.yml pour PostgreSQL ==="
cat << 'DOCKERCONF' > docker-compose.yml
services:
  fineract-db:
    image: postgres:15-alpine
    container_name: fineract-db
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: fineract_tenants
    ports:
      - "5432:5432"
    volumes:
      - fineract_db_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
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
      - fineract.tenant.db.server=fineract-db
      - fineract.tenant.db.port=5432
      - fineract.tenant.db.name=fineract_default
      - fineract.tenant.db.uid=postgres
      - fineract.tenant.db.pwd=postgres
      - fineract.db.tenant.store.connection.url=jdbc:postgresql://fineract-db:5432/fineract_tenants
      - fineract.db.tenant.store.username=postgres
      - fineract.db.tenant.store.password=postgres

volumes:
  fineract_db_data:
DOCKERCONF

echo "=== [3/3] Lancement de la stack ==="
docker compose up -d
docker compose logs -f fineract
