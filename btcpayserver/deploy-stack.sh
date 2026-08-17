#!/bin/bash

COMPOSE_FILE="docker-compose.yml"

echo "=== [1/4] Nettoyage complet (avec volumes Postgres pour repartir sur du propre) ==="
docker compose down -v

echo "=== [2/4] Création du fichier docker-compose.yml corrigé ==="
cat << 'EOL' > docker-compose.yml
services:
  bitcoind:
    image: bitcoin/bitcoin:27.0
    container_name: btcpayserver-bitcoind-1
    restart: unless-stopped
    volumes:
      - bitcoin_data:/home/bitcoin/.bitcoin
    ports:
      - "8332:8332"
      - "8333:8333"
      - "18332:18332"
      - "18333:18333"
      - "18443:18443"
      - "18444:18444"
    command:
      - -regtest=1
      - -server=1
      - -rpcallowip=0.0.0.0/0
      - -rpcbind=0.0.0.0

  nbxplorer:
    image: nicolasdorier/nbxplorer:2.6.9
    container_name: btcpayserver-nbxplorer-1
    restart: unless-stopped
    environment:
      - NBXPLORER_NETWORK=regtest
      - NBXPLORER_BITCOINDENDPOINT=http://bitcoind:18443
    depends_on:
      - bitcoind
    volumes:
      - nbxplorer_data:/root/.nbxplorer

  btcpayserver:
    image: btcpayserver/btcpayserver:2.4.1
    container_name: btcpayserver-btcpayserver-1
    restart: unless-stopped
    ports:
      - "49392:80"
    environment:
      - BTCPAY_NETWORK=regtest
      - BTCPAY_BITCOIN_UI=regtest
      - BTCPAY_NBXPLORER_BTC=http://nbxplorer:32839
    depends_on:
      - nbxplorer
      - postgres

  postgres:
    image: postgres:15
    container_name: btcpayserver-postgres-1
    restart: unless-stopped
    environment:
      - POSTGRES_USER=postgres
      - POSTGRES_PASSWORD=postgres
      - POSTGRES_DB=btcpayserver
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres"]
      interval: 5s
      timeout: 5s
      retries: 5

volumes:
  bitcoin_data:
  nbxplorer_data:
  postgres_data:
EOL

echo "=== [3/4] Démarrage de la stack ==="
docker compose up -d

echo "=== [4/4] État final des conteneurs ==="
docker compose ps
