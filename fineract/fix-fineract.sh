#!/usr/bin/env bash
set -e

COMPOSE_FILE="docker-compose.yml"

echo "=== 1. Nettoyage de la ligne obsolète 'version' ==="
if grep -q "^version:" "$COMPOSE_FILE"; then
    sed -i '/^version:/d' "$COMPOSE_FILE"
    echo "✔ Ligne 'version' supprimée avec succès."
else
    echo "✔ Aucune ligne 'version' obsolète détectée."
fi

echo "=== 2. Arrêt et suppression des anciens conteneurs ==="
docker compose down -v

echo "=== 3. Démarrage prioritaire de la base de données ==="
docker compose up -d fineract-db

echo "=== 4. Attente que MariaDB soit opérationnelle sur le port 3306 ==="
until docker compose exec fineract-db mariadb-admin ping -h localhost --silent 2>/dev/null; do
    echo "En attente de l'initialisation complète de MariaDB..."
    sleep 3
done

echo "✔ MariaDB est prête et accepte les connexions !"

echo "=== 5. Lancement du service Fineract ==="
docker compose up -d fineract

echo "=== 6. Suivi des logs Fineract ==="
docker compose logs -f fineract
