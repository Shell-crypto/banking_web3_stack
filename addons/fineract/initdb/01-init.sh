#!/bin/sh
# Crée les deux bases attendues par Fineract : le registre des tenants et le tenant « default ».
set -e
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres <<-EOSQL
  CREATE DATABASE fineract_tenants;
  CREATE DATABASE fineract_default;
EOSQL
