#!/bin/bash

echo "=== [1/3] Arrêt des conteneurs existants ==="
docker compose down

echo "=== [2/3] Démarrage de toute la stack (Bitcoin, NBXplorer, Postgres, BTCPay) ==="
docker compose up -d

echo "=== [3/3] État des conteneurs en cours ==="
docker compose ps

echo ""
echo "=== Affichage des logs (Appuyez sur Ctrl+C pour quitter les logs sans couper les conteneurs) ==="
docker compose logs -f btcpayserver
