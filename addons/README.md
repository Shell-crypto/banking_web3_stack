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
./stack.sh mt700       # compile le générateur SWIFT MT700 (Java 21 + Maven)
./stack.sh up corebanking     # + Fineract et sa base PostgreSQL (≈ 1 Gio mesuré ; 3 à 5 min au premier démarrage)
./stack.sh lc          # moteur de lettres de crédit sur Fineract + TigerBeetle + Temporal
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
└── trade-finance/         Maven : générateur MT700 (jar mt700-cli.jar) avec Prowide Core
```
