#!/bin/bash
# Crée une base et un compte dédiés par application (EspoCRM, Matomo) : aucune n'a accès à l'autre.
# Exécuté une seule fois, à l'initialisation du volume MariaDB. Les mots de passe viennent de l'environnement.
set -euo pipefail

mariadb -uroot -p"${MARIADB_ROOT_PASSWORD}" <<SQL
CREATE DATABASE IF NOT EXISTS espocrm CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE DATABASE IF NOT EXISTS matomo  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'espocrm'@'%' IDENTIFIED BY '${ESPOCRM_DB_PASSWORD}';
CREATE USER IF NOT EXISTS 'matomo'@'%'  IDENTIFIED BY '${MATOMO_DB_PASSWORD}';
GRANT ALL PRIVILEGES ON espocrm.* TO 'espocrm'@'%';
GRANT ALL PRIVILEGES ON matomo.*  TO 'matomo'@'%';
FLUSH PRIVILEGES;
SQL
