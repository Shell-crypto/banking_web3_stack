# Add-ons open source de la stack bancaire

Briques open source ajoutées à côté de Fineract, Kill Bill, Formance, Mojaloop et BTCPay :
grand livre haute performance, orchestration de workflows, rails de paiement, filtrage de
sanctions, bus d'événements, registre distribué et génération de lettres de crédit SWIFT.
S'y ajoutent les composants du plan AVANGARD : identité, secrets, politiques d'autorisation,
schémas d'événements, graphe, vecteurs, géospatial, analytique, CRM, newsletters, messagerie
interne et stockage adressé par contenu (voir « Plan AVANGARD » plus bas).

Tout est **autonome et local**. Le moteur de lettres de crédit est branché sur Fineract (voir sa
section) ; les autres briques ne sont pas encore reliées entre elles. Ce n'est pas une banque
prête pour la production, c'est un environnement de développement où chaque brique répond
réellement, vérifiée par `./stack.sh test`.

## Démarrage rapide

```bash
cd addons
./stack.sh up          # TigerBeetle + Temporal + Moov ACH + Moov Wire  (≈ 1,8 Gio de RAM mesurés)
./stack.sh up messaging dlt   # + Kafka + Besu                         (≈ +0,8 Gio)
./stack.sh pull compliance    # télécharge Watchman (1,5 Gio) ; puis :
./stack.sh up compliance      # + Watchman (≈ 3 Gio de RAM)
./stack.sh py          # crée .venv (client TigerBeetle, SDK Temporal, QuantLib)
./stack.sh mt700       # compile le générateur SWIFT MT700 (Java 21 + Maven)
./stack.sh up corebanking     # + Fineract et sa base PostgreSQL (≈ 1 Gio mesuré ; 3 à 5 min au premier démarrage)
./stack.sh lc          # moteur de lettres de crédit sur Fineract + TigerBeetle + Temporal
./stack.sh pull fabric data customer comms genesis   # images du plan AVANGARD (≈ 3 Gio ; reprise sur coupure)
./stack.sh up fabric   # OpenBao, OPA, NATS, Keycloak, Apicurio   (≈ 1 Gio)
./stack.sh up data     # Neo4j, Qdrant, PostGIS, ClickHouse       (≈ 0,8 Gio)
./stack.sh up customer comms genesis   # listmonk, EspoCRM, Matomo, Matrix, IPFS (≈ 0,6 Gio)
scripts/install-tools.sh               # CLI : opa, bao, nats, cosign, k6, restic, borg, kyverno, spire
./stack.sh test        # tests de fumée sur tous les services démarrés
./stack.sh test opa keycloak           # ou seulement sur certains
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
| [TigerBeetle](https://tigerbeetle.com) 0.17.9 | Grand livre en partie double, transferts en deux phases | Apache-2.0 | `127.0.0.1:3300` (protocole binaire, clients Python/Java/Go/Node/.NET/Rust) | `ledger` |
| [Temporal](https://temporal.io) 1.10.1 | Workflows durables (cycle de vie des crédits, des LC, maker-checker) | MIT | UI <http://127.0.0.1:8233>, gRPC `127.0.0.1:7233`, namespaces `default` et `banking` | `workflow` |
| [Moov ACH](https://github.com/moov-io/ach) v1.69.1 | Fichiers NACHA (virements/prélèvements US) : création, validation | Apache-2.0 | <http://127.0.0.1:8182/files> | `payments` |
| [Moov Wire](https://github.com/moov-io/wire) v0.15.7 | Messages Fedwire : création, validation | Apache-2.0 | <http://127.0.0.1:8183/files> | `payments` |
| [Moov Watchman](https://github.com/moov-io/watchman) v1.3.2 | Filtrage de sanctions (OFAC par défaut ; EU, UK, ONU en option). **Non testé ici** : image de 1,5 Gio non téléchargée | Apache-2.0 | <http://127.0.0.1:8084> | `compliance` |
| [Apache Kafka](https://kafka.apache.org) 4.4.0 | Bus d'événements (KRaft, un nœud) | Apache-2.0 | `127.0.0.1:9092` | `messaging` |
| [Hyperledger Besu](https://besu.hyperledger.org) 26.11.3 | Nœud Ethereum d'entreprise, réseau privé QBFT (1 validateur, chainId 1337, bloc toutes les 2 s) | Apache-2.0 | RPC <http://127.0.0.1:8546>, WS `ws://127.0.0.1:8547` | `dlt` |
| [Prowide Core](https://github.com/prowide/prowide-core) SRU2025-10.3.20 | Génération et lecture de messages SWIFT MT (MT700, MT760…) | Apache-2.0 | bibliothèque Java, démo dans `trade-finance/` | — |
| [Apache Fineract](https://fineract.apache.org) 1.12.1 | Cœur bancaire : clients, comptes d'épargne, blocage de fonds, retraits et dépôts. PostgreSQL 17 en base | Apache-2.0 | <http://127.0.0.1:8480/fineract-provider> (utilisateur de démonstration `mifos`) | `corebanking` |
| [QuantLib](https://www.quantlib.org) 1.44 | Courbes de taux, valorisation d'obligations et de dérivés | BSD-3-Clause | bibliothèque Python (`./stack.sh py`) | — |

## Essayer chaque brique

**TigerBeetle : blocage de provision d'une lettre de crédit** (transfert en deux phases,
rejet d'un dépassement, libération puis paiement) :

```bash
./stack.sh py && .venv/bin/python scripts/tigerbeetle_demo.py
```

**Version légère d'une LC, sans Fineract** : Temporal orchestre, TigerBeetle bloque puis règle (ou libère) les fonds.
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

## Moteur de lettres de crédit branché sur Fineract

Une lettre de crédit documentaire (LC) engage la banque à payer l'exportateur si les documents
sont conformes. Le moteur en gère le cycle de vie complet :

```
Fineract (comptes clients)        TigerBeetle (engagements)         Temporal (orchestration)
        │                                 │                                 │
 1. solde suffisant ? ◄──────────────────────────────────────────── VALIDATING
 2. blocage de la provision ◄─────────────────────────────────────── HOLDING_FUNDS
        │            engagement « pending » ◄─────────────────────── COMMITTING_LEDGER
        │                                 │      message MT700 (Prowide) ◄─ ISSUING_MT700
        │                                 │                                 │
        │                                 │            attente de l'examen des documents
        │                                 │                                 │
 conformes :  libère, débite l'importateur, crédite l'exportateur ◄─── SETTLING → SETTLED
        │            engagement confirmé, séquestre soldé                   │
 refusés   :  libère le blocage ◄─────────────────────────────────── RELEASING → REFUSED
        │            engagement annulé                                      │
        └──────────── rapprochement des deux livres ◄──────────────────────┘
```

**Statut de validation.** Les quatre scénarios et le test de rejeu passent de bout en bout avec Fineract 1.12.1,
Temporal, TigerBeetle et le générateur MT700 réels (essai du 2026-12-01).

**Qui fait quoi.** Fineract reste le livre de référence des soldes clients : il contrôle le
disponible et porte le blocage. TigerBeetle tient le sous-grand livre des engagements de la
banque (compte donneur d'ordre → séquestre → bénéficiaire) avec des transferts en deux phases.
À la fin, l'activité `reconcile` vérifie que les deux livres contiennent le même mouvement.

**Lancer** (après `./stack.sh up ledger workflow corebanking`, `py` et `mt700`) :

```bash
./stack.sh bootstrap      # produit, clients, comptes d'essai dans Fineract (rejouable)
./stack.sh lc             # les quatre scénarios ; ou : ./stack.sh lc conforme
```

| Scénario | Résultat attendu |
|---|---|
| `conforme` | `SETTLED` : l'importateur est débité de 5 000 EUR, l'exportateur crédité |
| `non-conforme` | `REFUSED` : blocage levé, aucun mouvement |
| `fonds-insuffisants` | `REJECTED` : rien n'est bloqué |
| `echec-emission` | `FAILED` : MT700 invalide (accent), les compensations lèvent blocage et engagement |

Le déroulement est visible dans l'UI Temporal (<http://127.0.0.1:8233>, namespace `banking`),
le blocage dans Fineract, les engagements dans TigerBeetle.

**Choix de conception**
- **Saga avec compensation.** Avant l'émission, un échec déclenche le déblocage Fineract et
  l'annulation TigerBeetle. Après la décision « documents conformes », le règlement est
  irrévocable : ses étapes sont rejouées sans limite jusqu'à réussite.
- **Rejeu sans double effet.** Chaque activité retrouve son effet avant de le refaire :
  numéro de reçu `<réf>-DEBIT` / `<réf>-CREDIT` pour les mouvements Fineract, motif
  « Provision LC <réf> » pour le blocage, identifiants dérivés de la référence pour TigerBeetle.
  `scripts/tests/test_lc_idempotence.py` le vérifie.
- **Retrait + dépôt plutôt que « transfert de compte ».** L'API de transfert de Fineract n'offre
  aucune clé de rejeu. Les retraits et dépôts acceptent un numéro de reçu, recherché avant d'agir.
- **Particularités de Fineract 1.12.** Il refuse `externalId` sur les dépôts, retraits et blocages
  (les versions de développement l'acceptent), exige un type de paiement (`Money Transfer`, id 1,
  réglable par `FINERACT_PAYMENT_TYPE_ID`), et n'expose pas le montant bloqué dans le résumé du
  compte : il se déduit du solde moins le disponible.
- **Message SWIFT contrôlé.** `trade-finance/` produit un jar (`mt700-cli.jar`) qui refuse les
  accents, les lignes trop longues et les montants à plus de 2 décimales, puis relit le
  message produit pour vérifier l'aller-retour.

**Limites**
- Entre la libération du blocage et le retrait, une autre opération pourrait consommer les
  fonds. Pour fermer cette fenêtre : séquestre réel dans un compte Fineract dédié plutôt qu'un blocage.
- La recherche d'un numéro de reçu ou d'un blocage parcourt les transactions du compte : correct pour
  une démonstration, à remplacer par une recherche indexée sur un compte à gros volume.
- Un blocage libéré perd son motif côté Fineract : le rejeu du blocage ne protège que tant qu'il est actif.
- Pas d'écritures comptables Fineract (règle comptable « aucune » sur le produit) ni de frais ni de commission.
- Le MT700 n'est pas transmis au réseau SWIFT, et aucun examen documentaire n'est automatisé :
  le signal « documents conformes ou non » est donné à la main.
- Comptes et mot de passe de démonstration (`mifos` / `password`) : à changer hors poste local.
- Les identifiants TigerBeetle dérivent des numéros de compte Fineract : repartir d'un TigerBeetle
  vierge (`./stack.sh reset --yes`) si on remplace la base Fineract.

## Plan AVANGARD : composants ajoutés

Seize services (cinq profils), dix CLI et deux outils Python, tous **vérifiés par une vraie
opération** dans `scripts/smoke-test.sh`, avec Fineract, Temporal et TigerBeetle démarrés en même
temps. RAM mesurée avec `docker stats` après les tests (Mio, au repos).
Licences relevées sur les dépôts amont : **à vérifier avant tout usage commercial** (AGPL, GPL et
éditions « entreprise » n'ont pas les mêmes obligations).

| Service | Version | Licence | Rôle | Accès local | Profil | RAM | Vérifié par |
|---|---|---|---|---|---|---|---|
| [OpenBao](https://openbao.org) | 2.7.3 | MPL-2.0 | Secrets (kv v2). **Mode dev : stockage en mémoire**, jeton racine fixe | <http://127.0.0.1:18200> | `fabric` | 24 | secret écrit puis relu (API et CLI `bao`) |
| [Open Policy Agent](https://www.openpolicyagent.org) | 1.23.0 | Apache-2.0 | Autorisation : quatre yeux, plafond de trésorerie, cloisonnement des domaines | <http://127.0.0.1:18181/v1/data> | `fabric` | 12 | 14 tests unitaires, décisions par l'API, charge k6 |
| [NATS](https://nats.io) JetStream | 2.15.3 | Apache-2.0 | Événements légers et flux persistants | `nats://127.0.0.1:14222`, supervision `:18222` | `fabric` | 6 | message publié puis relu dans un flux |
| [Keycloak](https://www.keycloak.org) | 26.8.2 | Apache-2.0 | Identité OIDC/OAuth2 ; royaume `avangard` : rôles `maker`, `checker`, `treasury`, `auditor`, `lc-engine`, client de service `lc-engine` | <http://127.0.0.1:18080> (admin : voir `.env.example`) | `fabric` | 690 | jeton de service obtenu, **ses rôles sont acceptés par OPA** |
| [Apicurio Registry](https://www.apicur.io/registry/) | 3.3.6 | Apache-2.0 | Schémas d'événements (JSON Schema, Avro, Protobuf, OpenAPI). Stockage en mémoire | <http://127.0.0.1:18083/apis/registry/v3> | `fabric` | 255 | schéma enregistré puis retrouvé |
| [Neo4j](https://neo4j.com) Community | 5.26.34 | GPL-3.0 (l'édition Enterprise est commerciale) | Graphe de relations (parties, flux) | <http://127.0.0.1:17474>, bolt `:17687` | `data` | 570 | graphe de paiements écrit puis interrogé en Cypher |
| [Qdrant](https://qdrant.tech) | 1.20.3 | Apache-2.0 | Recherche vectorielle (jamais un grand livre) | <http://127.0.0.1:16333> | `data` | 15–110 | plus proche voisin correct |
| [PostGIS](https://postgis.net) sur PostgreSQL 17 | 3.7 | GPL-2.0+ | Données géospatiales, instance distincte de celle de Fineract | `127.0.0.1:15433`, base `geo` | `data` | 4 | distance Paris–Londres : 344 km |
| [ClickHouse](https://clickhouse.com) | 26.9 | Apache-2.0 | Analytique et agrégations à grande échelle | <http://127.0.0.1:18123> | `data` | 140 | somme sur une table MergeTree |
| [listmonk](https://listmonk.app) | 6.2.0 | AGPL-3.0 | Newsletters et campagnes e-mail | <http://127.0.0.1:19009/admin> | `customer` | 20–30 | connexion, liste de diffusion créée puis relue |
| [EspoCRM](https://www.espocrm.com) | 10.1.5 | AGPL-3.0 (conditions commerciales distinctes) | Référentiel commercial : contacts, prospects, opportunités | <http://127.0.0.1:18085> | `customer` | 35–75 | prospect créé, relu et supprimé par l'API REST |
| [Matomo](https://matomo.org) | 6.0.0 | GPL-3.0 | Analytique web et comportementale | <http://127.0.0.1:18086> | `customer` | 70–230 | assistant d'installation servi (**à terminer dans le navigateur**) |
| [MariaDB](https://mariadb.org) | 11.8.10 | GPL-2.0 | Base d'EspoCRM et de Matomo (un compte par application) | interne | `customer` | 90–120 | bases et comptes créés |
| [Synapse](https://github.com/element-hq/synapse) | 1.166.0 | AGPL-3.0 | Messagerie interne Matrix (SQLite, sans fédération) | <http://127.0.0.1:18008> | `comms` | 60–105 | compte créé et connexion réussie |
| [Element Web](https://element.io) | 1.12.36 | AGPL-3.0 | Client Matrix | <http://127.0.0.1:18087> | `comms` | 10–40 | interface et configuration servies |
| [Kubo](https://github.com/ipfs/kubo) (IPFS) | 0.43.2 | MIT / Apache-2.0 | Stockage adressé par contenu, **hors ligne** (aucun échange avec le réseau public) | API `:15001`, passerelle `:18088` | `genesis` | 10–16 | contenu ajouté puis relu par son identifiant |

Au total ≈ 2,9 Gio pour ces seize services, qui tiennent ensemble à côté de TigerBeetle, Temporal et
Fineract. `./stack.sh up` compare la RAM disponible à ces mesures et refuse de démarrer un profil
qui ne tiendrait pas (`FORCE=1` pour passer outre).

**CLI** (`scripts/install-tools.sh`, versions épinglées, empreinte SHA-256 vérifiée quand l'éditeur en
publie une, installation sans root dans `~/.local/bin`) :

| Outil | Version | Licence | Vérifié par |
|---|---|---|---|
| `opa` | 1.23.0 | Apache-2.0 | `opa test fabric/opa` : 14 tests |
| `bao` | 2.7.3 | MPL-2.0 | `kv put` puis `kv get` sur OpenBao |
| `nats`, `nats-server` | 0.5.2 / 2.15.3 | Apache-2.0 | publication et relecture JetStream |
| `cosign` | 3.1.6 | Apache-2.0 | signature d'un fichier, vérification, rejet d'un fichier modifié (clé locale, sans journal de transparence) |
| `kyverno` | 1.20.0 | Apache-2.0 | politique `fabric/kyverno/avangard-baseline.yaml` : Pod conforme accepté, Pod en `latest` privilégié refusé |
| `spire-server`, `spire-agent` | 1.16.0 | Apache-2.0 | serveur autonome démarré, identité SPIFFE enregistrée puis relue |
| `k6` | 2.4.0 | AGPL-3.0 | 48 000 décisions OPA en 3 s (≈ 16 000 req/s, p95 0,5 ms, **en local**) |
| `restic` | 0.20.0 | BSD-2-Clause | sauvegarde chiffrée puis restauration identique |
| `borg` | 1.4.5 | BSD-3-Clause | archive créée puis relue (l'éditeur ne publie pas d'empreinte pour ce binaire) |
| `locust` | 2.47.0 | MIT | 3 000 requêtes d'utilisateurs simulés sur OPA, 0 échec (`uv tool install locust`) |
| `mlflow` | 3.18.0 | Apache-2.0 | serveur éphémère : expérience, exécution et métrique enregistrées puis relues (`uv tool install mlflow`) |

`install-tools.sh --check` affiche la version réellement installée ; `--list` les versions épinglées.
Les CLI qui n'ont de sens qu'avec un cluster Kubernetes (`kind`, `cmctl`, `cilium`, `velero`,
`clusterctl`, `virtctl`) sont épinglés mais installés seulement avec `install-tools.sh --k8s`.

**Chaîne vérifiée de bout en bout :** Keycloak émet un jeton pour le compte de service `lc-engine`,
OPA lit les rôles de ce jeton et autorise l'accès à `core-banking` — alors qu'un rôle `marketing`
est refusé sur `ledger`. Les politiques sont dans `fabric/opa/policies/`. Le moteur de lettres de
crédit n'appelle pas encore Keycloak ni OPA : c'est la prochaine étape logique.

## Plan AVANGARD : ce qui n'est pas installé, et pourquoi

**Déjà présents sur le poste avant cette session** (rien à réinstaller) : `kubectl`, Helm, K3s, k3d,
Minikube, OpenTofu, Ansible, CLI Argo CD, CLI Vault, Trivy, Grype, Syft, Gitleaks, Semgrep, Falco,
binaire ClickHouse, PostgreSQL, RabbitMQ (en écoute sur le port 5672). Sources déjà clonées :
Formance Ledger, Mojaloop, Trino. Fineract tourne depuis le profil `corebanking`.

**Exigent un cluster Kubernetes**, que ce poste ne fait pas tourner (Minikube a besoin du démon Docker,
arrêté et qui demande `sudo`) : Cilium, cert-manager, contrôleur Kyverno, intégration Kubernetes de
SPIRE, Velero, KEDA, serveur Argo CD, OpenCost, Chaos Mesh, Cluster API, KubeVirt, MetalLB. Harbor et
Backstage y ajoutent plusieurs Gio de RAM chacun. Les politiques Kyverno sont déjà testées hors cluster.

**Exigent root ou plusieurs machines** : OpenStack, Ceph et Rook, OpenZFS, OVN, Slurm, Wazuh
(l'indexeur impose `vm.max_map_count`, réglage noyau), Jitsi (UDP et réseau hôte), Mailu / Postfix /
Dovecot / Rspamd (le port 25 est pris par le poste), QGIS (paquet système). pgBackRest se compile
(`bzip2` et `libyaml` absents ici, pas de root) : à lancer plutôt dans un conteneur dédié.

**Faisables ici mais pas encore téléchargés** (de 0,1 à 2 Gio chacun, sur un réseau d'environ
0,3 Mo/s) : Debezium, OpenSearch, Superset, OpenMetadata, Chatwoot, Zammad, Mautic, MISP, Apache
Tika, OpenRefine, GeoServer, Flink, Blockscout, JupyterHub, Dagster, Feast, Evidently, Ray. Le
même mécanisme s'applique : une entrée dans `compose.yml`, une ligne dans `smoke-test.sh`.

**Licence ou pertinence à examiner avant installation** : TheHive 5 est distribué sous la licence de
StrangeBee, pas sous une licence libre ; OpenZeppelin Defender n'est pas entièrement libre ; Pulsar,
Hyperlane, IBC, The Graph et Cosmos SDK sont à évaluer après le choix de la chaîne principale
(le plan lui-même déconseille de multiplier les bus et les chaînes) ; vLLM et SGLang demandent un GPU.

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
- **Plan AVANGARD : réglages de laboratoire.** OpenBao tourne en mode dev (secrets **en mémoire**,
  perdus à l'arrêt), Apicurio garde ses schémas en mémoire, Keycloak est en `start-dev` sur HTTP avec
  une base H2, Synapse utilise SQLite. Les mots de passe, jetons et secrets de client du royaume
  Keycloak sont des valeurs de développement écrites dans le dépôt : ne jamais les réutiliser.
  Aucun de ces services n'est chiffré (HTTP) ni exposé hors de `127.0.0.1`.
- **Capacité.** Rien ici n'a été dimensionné pour 30 millions d'utilisateurs ni pour 10 milliards de
  dollars par jour : ce sont des composants à un seul nœud, validés fonctionnellement. Le test k6
  mesure une machine, pas une plateforme. Cette capacité demande une infrastructure multi-sites, des
  tests de charge dédiés, des audits indépendants, des partenaires de règlement et des autorisations
  réglementaires.
- **Réseau lent.** Les images pèsent de quelques dizaines de Mo à plus de 600 Mo. `./stack.sh pull`
  reprend après une coupure ; `install-tools.sh` conserve ses téléchargements partiels dans
  `~/.cache/avangard-tools`.
- **Configurations liées.** `comms/element-config.json` contient l'adresse de Synapse
  (`127.0.0.1:18008`) : l'adapter si `SYNAPSE_PORT` change.

## Et ensuite

1. Examen documentaire automatisé (Docling + LLM) qui envoie lui-même le signal de conformité.
2. Séquestre réel dans Fineract et écritures comptables (règle comptable « cash » sur le produit).
3. Publier les événements de la LC sur Kafka et filtrer chaque partie avec Watchman.

## Fichiers

```
addons/
├── compose.yml            services et profils
├── stack.sh               up / down / status / logs / test / py / mt700 / bootstrap / lc / reset
├── besu/config.json       paramètres de la genèse QBFT
├── .env.example           versions et ports
├── requirements.txt       bibliothèques Python des démos
├── scripts/
│   ├── smoke-test.sh      tests de fumée
│   ├── tigerbeetle_demo.py
│   ├── lc_workflow_demo.py  version légère (Temporal + TigerBeetle, sans Fineract)
│   ├── lc_demo.py           moteur LC complet : quatre scénarios vérifiés
│   ├── lc_workflow.py       workflow Temporal (saga)
│   ├── lc_activities.py     activités : Fineract, TigerBeetle, MT700, rapprochement
│   ├── fineract_client.py   client REST Fineract (bibliothèque standard)
│   ├── fineract_bootstrap.py  produit, clients et comptes d'essai
│   ├── tests/               test de rejeu des activités
│   └── testdata/          exemples ACH et Fedwire (dépôts moov-io, Apache-2.0)
├── fineract/initdb/       création des bases PostgreSQL de Fineract
├── fabric/
│   ├── opa/policies/      politiques d'autorisation (quatre yeux, cloisonnement) ; tests dans opa/tests/
│   ├── keycloak/          royaume « avangard » importé au démarrage
│   └── kyverno/           politique de base des Pods (ValidatingPolicy) et Pods d'essai
├── customer/mariadb-init/ bases et comptes d'EspoCRM et de Matomo
├── comms/element-config.json  configuration d'Element Web
├── scripts/install-tools.sh   CLI du plan AVANGARD (versions épinglées, empreintes vérifiées)
├── scripts/testdata/k6-opa.js test de charge OPA
└── trade-finance/         Maven : générateur MT700 (jar mt700-cli.jar) avec Prowide Core
```
