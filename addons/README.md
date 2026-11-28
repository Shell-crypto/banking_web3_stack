# Add-ons open source de la stack bancaire

Briques open source ajoutées à côté de Fineract, Kill Bill, Formance, Mojaloop et BTCPay :
grand livre haute performance, orchestration de workflows, rails de paiement, filtrage de
sanctions, bus d'événements, registre distribué et génération de lettres de crédit SWIFT.

Tout est **autonome et local** : ces services ne sont pas encore branchés sur Fineract
(voir « Et ensuite »). Ce n'est pas une banque prête pour la production, c'est un
environnement de développement où chaque brique répond réellement.

## Démarrage rapide

```bash
cd addons
./stack.sh up          # TigerBeetle + Temporal + Moov ACH + Moov Wire  (≈ 1,8 Gio de RAM mesurés)
./stack.sh up messaging dlt   # + Kafka + Besu                         (≈ +0,8 Gio)
./stack.sh pull compliance    # télécharge Watchman (1,5 Gio) ; puis :
./stack.sh up compliance      # + Watchman (≈ 3 Gio de RAM)
./stack.sh py          # crée .venv (client TigerBeetle, SDK Temporal, QuantLib)
./stack.sh test        # tests de fumée sur tous les services démarrés
./stack.sh down        # arrête tout, conserve les données
./stack.sh reset --yes # supprime aussi volumes et données
```

`stack.sh` utilise Docker si le démon répond. Sinon il bascule sur **Podman rootless**
(service d'API utilisateur temporaire, sans `sudo`). Pour utiliser Docker :
`sudo systemctl start docker`.

Réglages facultatifs : copier `.env.example` en `.env`.
Tous les ports sont publiés sur `127.0.0.1` uniquement.

## Ce qui est installé

| Brique | Rôle | Licence | Accès local | Profil |
|---|---|---|---|---|
| [TigerBeetle](https://tigerbeetle.com) 0.17.9 | Grand livre en partie double, transferts en deux phases | Apache-2.0 | `127.0.0.1:3000` (protocole binaire, clients Python/Java/Go/Node/.NET/Rust) | `ledger` |
| [Temporal](https://temporal.io) 1.10.1 | Workflows durables (cycle de vie des crédits, des LC, maker-checker) | MIT | UI <http://127.0.0.1:8233>, gRPC `127.0.0.1:7233`, namespaces `default` et `banking` | `workflow` |
| [Moov ACH](https://github.com/moov-io/ach) v1.69.1 | Fichiers NACHA (virements/prélèvements US) : création, validation | Apache-2.0 | <http://127.0.0.1:8182/files> | `payments` |
| [Moov Wire](https://github.com/moov-io/wire) v0.15.7 | Messages Fedwire : création, validation | Apache-2.0 | <http://127.0.0.1:8183/files> | `payments` |
| [Moov Watchman](https://github.com/moov-io/watchman) v1.3.2 | Filtrage de sanctions (OFAC par défaut ; EU, UK, ONU en option). **Non testé ici** : image de 1,5 Gio non téléchargée | Apache-2.0 | <http://127.0.0.1:8084> | `compliance` |
| [Apache Kafka](https://kafka.apache.org) 4.4.0 | Bus d'événements (KRaft, un nœud) | Apache-2.0 | `127.0.0.1:9092` | `messaging` |
| [Hyperledger Besu](https://besu.hyperledger.org) 26.11.3 | Nœud Ethereum d'entreprise, réseau privé QBFT (1 validateur, chainId 1337, bloc toutes les 2 s) | Apache-2.0 | RPC <http://127.0.0.1:8546>, WS `ws://127.0.0.1:8547` | `dlt` |
| [Prowide Core](https://github.com/prowide/prowide-core) SRU2025-10.3.20 | Génération et lecture de messages SWIFT MT (MT700, MT760…) | Apache-2.0 | bibliothèque Java, démo dans `trade-finance/` | — |
| [QuantLib](https://www.quantlib.org) 1.44 | Courbes de taux, valorisation d'obligations et de dérivés | BSD-3-Clause | bibliothèque Python (`./stack.sh py`) | — |

## Essayer chaque brique

**TigerBeetle : blocage de provision d'une lettre de crédit** (transfert en deux phases,
rejet d'un dépassement, libération puis paiement) :

```bash
./stack.sh py && .venv/bin/python scripts/tigerbeetle_demo.py
```

**Cycle de vie complet d'une LC** : Temporal orchestre, TigerBeetle bloque puis règle (ou libère) les fonds.
Les exécutions sont visibles dans l'UI Temporal (namespace `banking`) :

```bash
.venv/bin/python scripts/lc_workflow_demo.py conforme       # documents conformes  → SETTLED
.venv/bin/python scripts/lc_workflow_demo.py non-conforme   # documents refusés    → REFUSED
```

**Lettre de crédit SWIFT MT700** (génère le message, le relit, vérifie l'aller-retour) :

```bash
cd trade-finance && mvn -q compile exec:java
```

**Fichier ACH** :

```bash
curl -s -X POST --data-binary @scripts/testdata/ppd-debit.ach http://127.0.0.1:8182/files/create | jq .id
```

**Message Fedwire** :

```bash
curl -s -X POST --data-binary @scripts/testdata/fedWireMessage-CustomerTransfer.txt http://127.0.0.1:8183/files/create | jq .id
```

**Sanctions** (après `./stack.sh up compliance`, attendre l'indexation de la liste) :

```bash
curl -s http://127.0.0.1:8084/v2/listinfo | jq .
curl -s "http://127.0.0.1:8084/v2/search?type=person&name=Dmitry+Khoroshev&minMatch=0.80&limit=1" | jq '.entities[0].match'
```

**Kafka** (le port 9092 est annoncé tel quel aux clients ; avec Podman, exporter d'abord
`DOCKER_HOST=unix://$XDG_RUNTIME_DIR/podman/podman.sock`) :

```bash
docker compose -p banking-addons -f compose.yml --profile all exec kafka \
  /opt/kafka/bin/kafka-topics.sh --bootstrap-server localhost:9092 --create --topic transactions
```

**Besu** :

```bash
curl -s -X POST -H 'Content-Type: application/json' \
  --data '{"jsonrpc":"2.0","method":"eth_blockNumber","params":[],"id":1}' http://127.0.0.1:8546
```

Le compte `0xfe3b557e8fb62b89f4916b721be55ceb828dbd73` est préfinancé (10 000 ETH). Sa clé
privée figure dans la documentation de Besu (« accounts for testing ») : elle est publique,
donc à réserver aux essais locaux. Besu 26.x a supprimé le réseau `dev` ; la genèse et la clé
du validateur sont générées au premier `./stack.sh up dlt` dans `data/besu/` (configuration
dans `besu/config.json`).

## Ce qui n'est volontairement pas installé

| Brique | Raison |
|---|---|
| Apache Fineract CN | Dépôts `apache/fineract-cn-*` archivés (dernier commit en 2023). Le Fineract 1.x du dépôt est le seul maintenu. |
| jPOS (commutation ISO 8583) | Framework Java sous **AGPL-3.0**, pas un serveur prêt à lancer : un usage commercial impose de publier le code ou d'acheter la licence. À intégrer dans un projet Java dédié. |
| Hyperledger Fabric, FireFly, Cacti, Corda, DAML | Projets actifs mais chacun demande son propre outil d'amorçage (binaires et conteneurs multiples, consortium à définir) et plusieurs Gio de RAM. À monter sur une machine dédiée ou un cluster, pas sur ce poste. |
| OpenCBDC | Dépôt peu actif (dernier commit en mars 2025) et prototype de recherche. |
| ORE, Strata | Bibliothèques de risque à intégrer dans du code. QuantLib couvre le calcul de base ici. |
| Memgraph | Licence BSL (source disponible, pas open source au sens OSI). NetworkX ou Neo4j Community sont des alternatives. |
| OpenSanctions | Données sous licence non commerciale : usage en production soumis à une licence payante. Watchman charge déjà OFAC, UE, UK et ONU. |
| Docling, Typst | Facultatifs : `pip install docling` (plusieurs Gio avec PyTorch) pour lire les documents scannés, `pip install typst` pour produire des PDF. |

## Limites à connaître

- **Réglages de développement.** TigerBeetle tourne avec `--development` sur un seul réplica
  (en production : 3 ou 6 réplicas, sans cette option). Temporal est le serveur de dev (SQLite).
  Kafka a un seul courtier en clair. Watchman, ACH et Wire n'ont **aucune authentification** :
  ne jamais les exposer hors de la machine sans passerelle.
- **Pas de réseau SWIFT.** Le démo MT700 produit un message syntaxiquement valide. L'envoyer
  suppose une adhésion SWIFT (BIC, Alliance Access ou Gateway). Prowide Core contrôle la
  syntaxe des champs, pas les règles réseau complètes ni la conformité UCP 600.
- **Pas de conformité réglementaire.** Aucun KYC, aucune piste d'audit signée, aucune
  réconciliation. Ces briques sont des composants, pas un système bancaire agréé.
- **Ressources.** TigerBeetle réserve ≈ 1,7 Gio de RAM et crée un fichier de données de ≈ 1 Gio
  (`data/tigerbeetle/`).
  `./stack.sh up compliance` refuse de démarrer sous 4 Gio disponibles (`FORCE=1` pour passer outre).

## Et ensuite

1. Brancher Fineract sur TigerBeetle : écrire un service qui reflète les écritures comptables
   de Fineract dans le grand livre et les rapproche.
2. Modéliser le cycle de vie d'une LC en workflow Temporal (émission → amendement →
   présentation → paiement) et lui faire appeler le démo MT700 et TigerBeetle.
3. Publier les événements de paiement sur Kafka et filtrer chaque virement avec Watchman.

## Fichiers

```
addons/
├── compose.yml            services et profils
├── stack.sh               up / down / status / logs / test / py / reset
├── besu/config.json       paramètres de la genèse QBFT
├── .env.example           versions et ports
├── requirements.txt       bibliothèques Python des démos
├── scripts/
│   ├── smoke-test.sh      tests de fumée
│   ├── tigerbeetle_demo.py
│   ├── lc_workflow_demo.py  Temporal + TigerBeetle : cycle de vie d'une LC
│   └── testdata/          exemples ACH et Fedwire (dépôts moov-io, Apache-2.0)
└── trade-finance/         démo Maven : message SWIFT MT700 avec Prowide Core
```
