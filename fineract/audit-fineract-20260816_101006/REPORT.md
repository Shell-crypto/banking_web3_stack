# FINERACT FORENSIC AUDIT

Generated: 2026-08-16T10:10:06+02:00
Repository: /home/alchimiste/banking_web3_stack/fineract
Report: /home/alchimiste/banking_web3_stack/fineract/audit-fineract-20260816_101006


================================================================
## SYSTEM IDENTITY
================================================================

$ hostnamectl
 Static hostname: omen-debian
       Icon name: computer-laptop
         Chassis: laptop 💻
      Machine ID: a7e5a317b9d5418396a11573008b5cae
         Boot ID: 8addf44145c7410892769c07185d364f
Operating System: Debian GNU/Linux 13 (trixie)
          Kernel: Linux 6.12.101+deb13-amd64
    Architecture: x86-64
 Hardware Vendor: HP
  Hardware Model: OMEN MAX Gaming Laptop 16-ah0xxx
Firmware Version: F.22
   Firmware Date: Wed 2026-04-29
    Firmware Age: 3month 2w 4d

$ uname -a
Linux omen-debian 6.12.101+deb13-amd64 #1 SMP PREEMPT_DYNAMIC Debian 6.12.101-1 (2026-08-05) x86_64 GNU/Linux

$ cat /etc/os-release
PRETTY_NAME="Debian GNU/Linux 13 (trixie)"
NAME="Debian GNU/Linux"
VERSION_ID="13"
VERSION="13 (trixie)"
VERSION_CODENAME=trixie
DEBIAN_VERSION_FULL=13.6
ID=debian
HOME_URL="https://www.debian.org/"
SUPPORT_URL="https://www.debian.org/support"
BUG_REPORT_URL="https://bugs.debian.org/"

$ uptime
 10:10:07 up 2 days, 23:44,  1 user,  load average: 7,62, 6,47, 5,87

$ date -Is
2026-08-16T10:10:07+02:00

================================================================
## CPU / MEMORY / DISK
================================================================

$ nproc
24

$ free -h
               total       utilisé      libre     partagé tamp/cache   disponible
Mem:            30Gi        25Gi       1,0Gi       2,4Gi       6,8Gi       4,9Gi
Échange:        29Gi        16Gi        12Gi

$ df -h /home/alchimiste/banking_web3_stack/fineract
Sys. de fichiers Taille Utilisé Dispo Uti% Monté sur
/dev/nvme0n1p3     924G    292G  629G  32% /

$ lsblk
NAME        MAJ:MIN RM   SIZE RO TYPE MOUNTPOINTS
nvme0n1     259:0    0 953,9G  0 disk 
├─nvme0n1p1 259:1    0   487M  0 part /boot/efi
├─nvme0n1p2 259:2    0  29,8G  0 part [SWAP]
└─nvme0n1p3 259:3    0 923,6G  0 part /

================================================================
## SOFTWARE VERSIONS
================================================================

$ docker --version
Docker version 26.1.5+dfsg1, build a72d7cd

$ docker compose version
Docker Compose version 2.26.1-4

$ java -version
openjdk version "21.0.12" 2026-07-21
OpenJDK Runtime Environment (build 21.0.12+8-1-deb13u1-Debian)
OpenJDK 64-Bit Server VM (build 21.0.12+8-1-deb13u1-Debian, mixed mode, sharing)

$ git --version
git version 2.47.3

$ psql --version
psql (PostgreSQL) 17.10 (Debian 17.10-0+deb13u1)

$ curl --version
curl 8.14.1 (x86_64-pc-linux-gnu) libcurl/8.14.1 OpenSSL/3.5.6 zlib/1.3.1 brotli/1.1.0 zstd/1.5.7 libidn2/2.3.8 libpsl/0.21.2 libssh2/1.11.1 nghttp2/1.64.0 nghttp3/1.8.0 librtmp/2.3 OpenLDAP/2.6.10
Release-Date: 2025-06-04, security patched: 8.14.1-2+deb13u4
Protocols: dict file ftp ftps gopher gophers http https imap imaps ipfs ipns ldap ldaps mqtt pop3 pop3s rtmp rtsp scp sftp smb smbs smtp smtps telnet tftp ws wss
Features: alt-svc AsynchDNS brotli GSS-API HSTS HTTP2 HTTP3 HTTPS-proxy IDN IPv6 Kerberos Largefile libz NTLM PSL SPNEGO SSL threadsafe TLS-SRP UnixSockets zstd

================================================================
## PROJECT STRUCTURE
================================================================

$ git rev-parse --show-toplevel
/home/alchimiste/banking_web3_stack/fineract

$ git rev-parse --short HEAD
106a694eb

$ git status --short
 M docker-compose.yml
?? audit-fineract-20260816_101006/
?? docker-compose.yml.mariadb-backup
?? fineract-audit.sh
?? fix-fineract.sh

$ git branch --show-current
develop

================================================================
## COMPOSE FILE
================================================================
--- docker-compose.yml ---
services:
  fineract-db:
    image: postgres:17
    container_name: fineract-db
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: ***REDACTED***
      POSTGRES_DB: fineract_tenants
    volumes:
      - fineract_postgres_data:/var/lib/postgresql/data
    ports:
      - "5433:5432"
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres -d fineract_tenants"]
      interval: 5s
      timeout: 5s
      retries: 20

  fineract:
    image: apache/fineract:latest
    container_name: fineract
    depends_on:
      fineract-db:
        condition: service_healthy
    ports:
      - "8443:8443"
    environment:
      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
      FINERACT_DEFAULT_TENANTDB_PORT: 5432
      FINERACT_DEFAULT_TENANTDB_UID: postgres
      FINERACT_DEFAULT_TENANTDB_PWD: ***REDACTED***
      FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
      FINERACT_DEFAULT_TENANTDB_TIMEZONE: UTC
      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants

volumes:
  fineract_postgres_data:

================================================================
## ALL COMPOSE FILES
================================================================
./docker-compose-community-app.yml
./docker-compose-custom.yml
./docker-compose-development.yml
./docker-compose-mariadb-test.yml
./docker-compose-mariadb.yml
./docker-compose-mysql-test.yml
./docker-compose-mysql.yml
./docker-compose-oauth2-test.yml
./docker-compose-postgresql-activemq.yml
./docker-compose-postgresql-kafka-msk.yml
./docker-compose-postgresql-kafka.yml
./docker-compose-postgresql-test-activemq.yml
./docker-compose-postgresql-test.yml
./docker-compose-postgresql.yml
./docker-compose-twofactor-test.yml
./docker-compose-web-app.yml
./docker-compose.yml

================================================================
## DOCKER CONTAINERS
================================================================

$ docker ps -a --no-trunc
CONTAINER ID                                                       IMAGE                                                COMMAND                                                                                                                                                                                                                                                                                                                                      CREATED        STATUS                         PORTS                                                                                            NAMES
3eacd3cf56a23f9629c1b7805f96c1e4f51afaddf9ceaec07677d986113877a1   apache/fineract:latest                               "java -cp @/app/jib-classpath-file org.apache.fineract.ServerApplication -Duser.home=/tmp -Dfile.encoding=UTF-8 -Duser.timezone=UTC -Djava.security.egd=file:/dev/./urandom"                                                                                                                                                                 5 hours ago    Exited (1) 5 hours ago                                                                                                          fineract
6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf   postgres:17                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              5 hours ago    Up 5 hours (healthy)           0.0.0.0:5433->5432/tcp, :::5433->5432/tcp                                                        fineract-db
046cb49a427bd5c789513799045273942578b0c03ac61a5aa459699d6f20e341   codercom/code-server:latest                          "/usr/bin/entrypoint.sh --bind-addr 0.0.0.0:8080 ."                                                                                                                                                                                                                                                                                          37 hours ago   Up 33 hours                    0.0.0.0:3000->8080/tcp, :::3000->8080/tcp                                                        eclipse-theia
9ec524abae68de1fb80a55c519366e4de68fca3a9907d2b3b0ac4cf5db9e80d8   hummingbot/dashboard:latest                          "/bin/bash -lc 'conda activate dashboard && streamlit run main.py'"                                                                                                                                                                                                                                                                          37 hours ago   Up 37 hours                    0.0.0.0:8501->8501/tcp, :::8501->8501/tcp                                                        dashboard
a244e00a2f441ada0585b3dba2afa08852110c0d13c9fab50091020cbd83cc25   btcpayserver-btcpayserver                            "/app/docker-entrypoint.sh"                                                                                                                                                                                                                                                                                                                  41 hours ago   Up 41 hours                    0.0.0.0:49392->80/tcp, :::49392->80/tcp                                                          btcpayserver-btcpayserver-1
4384f357d949b7836b8e8ab97f62bce60669df56b0d2733635b47657a779a753   nicolasdorier/nbxplorer:2.3.52                       "dotnet NBXplorer.dll"                                                                                                                                                                                                                                                                                                                       41 hours ago   Exited (0) 41 hours ago                                                                                                         btcpayserver-nbxplorer-1
ba96e197c2aaadc389fe63f9ded4cd9996a58f2e825420a89c44cad8215ece99   bitcoin/bitcoin:27.0                                 "/entrypoint.sh -regtest -server=1 -rpcbind=0.0.0.0 -rpcallowip=0.0.0.0/0 -rpcuser=btcpay -rpcpassword=btcpay -fallbackfee=0.0002"                                                                                                                                                                                                           41 hours ago   Up 41 hours                    8332-8333/tcp, 18332-18333/tcp, 18443-18444/tcp, 38332-38333/tcp                                 btcpayserver-bitcoind-1
695b44f7b72b4aace8dbfd4fefdccf5da6ae8ca07f70e3223f234c5a8158cfe0   postgres:15                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              41 hours ago   Up 41 hours (healthy)          5432/tcp                                                                                         btcpayserver-postgres-1
1a6d1891beeebf7ee6b753521d340633a7eab6c72fa230656d149078013b9809   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Created                                                                                                                         oracle-forge-postgres-1
52df94370f5c7a806a35212de9ad68cb4044d189601bbdd0626cbddf2164b357   grafana/grafana:10.2.0                               "/run.sh"                                                                                                                                                                                                                                                                                                                                    2 days ago     Created                                                                                                                         oracle-forge-grafana-1
1d2eb73138738ba27c1bfd7ac83384f5e7fc91a17fe51156e696af78ca422019   prom/prometheus:v2.50.0                              "/bin/prometheus --config.file=/etc/prometheus/prometheus.yml --storage.tsdb.path=/prometheus --web.console.libraries=/usr/share/prometheus/console_libraries --web.console.templates=/usr/share/prometheus/consoles"                                                                                                                        2 days ago     Created                                                                                                                         oracle-forge-prometheus-1
a8c1d35261ef63e25445f2e91af95b22e9fe9ccf9d15b54f602f24ed4b969e09   redis:7-alpine                                       "docker-entrypoint.sh redis-server"                                                                                                                                                                                                                                                                                                          2 days ago     Created                                                                                                                         oracle-forge-redis-1
b7f016128521180f3cee35106a92ffb03de933fa0f8fa2eec558067763ceeebc   grafana/grafana:10.2.0                               "/run.sh"                                                                                                                                                                                                                                                                                                                                    2 days ago     Up 2 days                      0.0.0.0:3005->3000/tcp, :::3005->3000/tcp                                                        testsystemoracleflash-grafana-1
ff185d4b457fd3d423b313ff0dac98c694e0b05ab21dfd8d4bef1b3a62ac49b6   prom/prometheus:v2.50.0                              "/bin/prometheus --config.file=/etc/prometheus/prometheus.yml --storage.tsdb.path=/prometheus --web.console.libraries=/usr/share/prometheus/console_libraries --web.console.templates=/usr/share/prometheus/consoles"                                                                                                                        2 days ago     Up 2 days                      0.0.0.0:9090->9090/tcp, :::9090->9090/tcp                                                        testsystemoracleflash-prometheus-1
42b88eabca6e88cdbadc8b6242a71f8c49b037210a62b28119faa936aba0b4cc   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Up 2 days                      0.0.0.0:5432->5432/tcp, :::5432->5432/tcp                                                        testsystemoracleflash-postgres-1
cad521bbb6a52c08e0516d3bd8d3d0c394f0fde33b8d2d2ea49ef374b055b4c0   rancher/k3s:v1.27.4-k3s1                             "/bin/k3s server --tls-san 127.0.0.1"                                                                                                                                                                                                                                                                                                        2 days ago     Up 2 days                      0.0.0.0:6443->6443/tcp, :::6443->6443/tcp                                                        testsystemoracleflash-k3s-1
72c114e823baccacb44d59d512641fa7ba133e17cc3339bc72963ace2e72c407   redis:7-alpine                                       "docker-entrypoint.sh redis-server"                                                                                                                                                                                                                                                                                                          2 days ago     Up 2 days                      0.0.0.0:6380->6379/tcp, :::6380->6379/tcp                                                        testsystemoracleflash-redis-1
b0423e3a83924f4b2d81d5dcb2f086f9d7d47e161002ff07cc4b6da499092c2f   tronbox/tre:latest                                   "./quickstart v2.0.0"                                                                                                                                                                                                                                                                                                                        2 days ago     Restarting (1) 8 seconds ago                                                                                                    tron-private-node
8b3deaa4c6d36c58b7f34dcb43b872bbcfbc4335fdf81b050f46dd02960da10f   remixproject/remix-ide:latest                        "/docker-entrypoint.sh nginx -g 'daemon off;'"                                                                                                                                                                                                                                                                                               2 days ago     Up 2 days                      0.0.0.0:8080->80/tcp, :::8080->80/tcp                                                            remix-ide
1a560a1bf095e5b68b6af913f00b71f7c7973f44644f1275c57fecf5fc4d8593   hyperledger/besu:latest                              "besu-entry.sh --network=dev --rpc-http-enabled --rpc-http-cors-origins=* --rpc-http-api=ETH,NET,WEB3,PERM,ADMIN"                                                                                                                                                                                                                            2 days ago     Up 2 days (healthy)            8546-8547/tcp, 8550-8551/tcp, 0.0.0.0:8545->8545/tcp, :::8545->8545/tcp, 30303/tcp               hyperledger-besu
82a1b385ef5e89f8a98127be6ceff6bd8bec0c2b8019bfed3089f4d473efadb9   kong:3.5                                             "/docker-entrypoint.sh kong docker-start"                                                                                                                                                                                                                                                                                                    3 days ago     Created                                                                                                                         fin_kong
1072017fcbde378fe93cb3f2f2090dfca2f87f3743508362e48c55642953f8b5   kong:3.5                                             "/docker-entrypoint.sh kong migrations bootstrap"                                                                                                                                                                                                                                                                                            3 days ago     Created                                                                                                                         fin_kong_migration
a0298c000d8f2949ee4dc6ea2bcbabf27766eff53d4c30dfaa890ab409e938a9   grafana/grafana:10.2.2                               "/run.sh"                                                                                                                                                                                                                                                                                                                                    3 days ago     Created                                                                                                                         fin_grafana
2316ce2e6d8e1af5f8946eda7e8bc8071c26b1970bdaa4573b55f07b30b56f07   hashicorp/vault:1.15                                 "docker-entrypoint.sh server -dev"                                                                                                                                                                                                                                                                                                           3 days ago     Exited (0) 3 days ago                                                                                                           fin_vault
240221eeb5d76c7049e6e99b50187ec19c22df62825178a7ba5aa81c3e0b00df   docker.redpanda.com/redpandadata/redpanda:v23.3.10   "/entrypoint.sh 'redpanda start' '--smp 1' '--memory 1G' '--reserve-memory 0M' --overprovisioned '--node-id 0' '--kafka-addr PLAINTEXT://0.0.0.0:29092,OUTSIDE://0.0.0.0:9092' '--advertise-kafka-addr PLAINTEXT://redpanda:29092,OUTSIDE://localhost:9092' '--pandaproxy-addr 0.0.0.0:8082' '--advertise-pandaproxy-addr localhost:8082'"   3 days ago     Exited (0) 3 days ago                                                                                                           fin_redpanda
daef0ec1767e4587bbc9bd8092886a24605284e04b3d326f0448d57c98ff247e   prom/prometheus:v2.48.0                              "/bin/prometheus --config.file=/etc/prometheus/prometheus.yml --storage.tsdb.path=/prometheus --web.console.libraries=/usr/share/prometheus/console_libraries --web.console.templates=/usr/share/prometheus/consoles"                                                                                                                        3 days ago     Created                                                                                                                         fin_prometheus
79c325f47dade3de2d352c269ff3b5cd9ea9cb5305b62686f069aa91b6df16b5   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              3 days ago     Exited (0) 3 days ago                                                                                                           fin_kong_db
230d11506086dfff51ecc08b121f3d112ebd94a6a13cc77dc9a13855317b10cd   qdrant/qdrant:latest                                 "./entrypoint.sh"                                                                                                                                                                                                                                                                                                                            7 days ago     Up 3 days                                                                                                                       zeus-qdrant
e74bbebdc610c2d26f5443ee7b0d4f548215c0b58718cc0bf5b24ea7732b2b56   ghcr.io/open-webui/open-webui:main                   "bash start.sh"                                                                                                                                                                                                                                                                                                                              9 days ago     Up 3 days (healthy)            0.0.0.0:3001->8080/tcp, :::3001->8080/tcp                                                        zeus-webui
3cfcde9d895ede901ca63c1e3e49584c5450c0b1fae49137a6076f1c2c30a6f2   vaultwarden/server:latest                            "/start.sh"                                                                                                                                                                                                                                                                                                                                  9 days ago     Up 3 days (healthy)            0.0.0.0:8086->80/tcp, :::8086->80/tcp                                                            vaultwarden
23455eff3c49ac62ea7f0d219891b8509221a576270d548f1c0b42766c6c18ee   louislam/uptime-kuma:latest                          "/usr/bin/dumb-init -- extra/entrypoint.sh node server/server.js"                                                                                                                                                                                                                                                                            9 days ago     Up 37 hours (healthy)          0.0.0.0:3002->3001/tcp, :::3002->3001/tcp                                                        uptime-kuma
2af41bcf6ecc5ddcd03465d91c428b9c2b519d65a6cb16787fa4d6f1306a5f01   questdb/questdb                                      "/docker-entrypoint.sh"                                                                                                                                                                                                                                                                                                                      9 days ago     Up 3 days                      0.0.0.0:8812->8812/tcp, :::8812->8812/tcp, 0.0.0.0:9000->9000/tcp, :::9000->9000/tcp, 9009/tcp   questdb
adf2b72dacc55aa490978b49e7fd61eb6653793a9f1b3ea33d6d10d33ed0f5a8   portainer/portainer-ce:latest                        "/portainer"                                                                                                                                                                                                                                                                                                                                 2 weeks ago    Up 3 days                      0.0.0.0:8000->8000/tcp, :::8000->8000/tcp, 0.0.0.0:9443->9443/tcp, :::9443->9443/tcp, 9000/tcp   portainer

================================================================
## FINERACT CONTAINER INSPECT
================================================================

Name=/fineract
Image=apache/fineract:latest
ImageID=sha256:bddc1ceac127c242d12c805f62a1606ee826fd477bbc1aa418875284cc050f16
Created=2026-08-16T03:33:18.481562644Z
Path=java
Args=["-cp","@/app/jib-classpath-file","org.apache.fineract.ServerApplication","-Duser.home=/tmp","-Dfile.encoding=UTF-8","-Duser.timezone=UTC","-Djava.security.egd=file:/dev/./urandom"]
Entrypoint=["java","-cp","@/app/jib-classpath-file","org.apache.fineract.ServerApplication"]
Cmd=["-Duser.home=/tmp","-Dfile.encoding=UTF-8","-Duser.timezone=UTC","-Djava.security.egd=file:/dev/./urandom"]
Status=exited
ExitCode=1
Started=2026-08-16T03:33:19.293746772Z
Finished=2026-08-16T03:33:32.145001503Z
RestartCount=0


================================================================
## FINERACT ENVIRONMENT
================================================================

FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
FINERACT_DEFAULT_TENANTDB_PORT=5432
FINERACT_DEFAULT_TENANTDB_PWD=***REDACTED***
FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC
FINERACT_DEFAULT_TENANTDB_UID=postgres
FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
JAVA_HOME=/usr/lib/jvm/zulu21
LANG=en_US.UTF-8
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

================================================================
## FINERACT FINERACT/HIKARI ENVIRONMENT
================================================================
FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
FINERACT_DEFAULT_TENANTDB_PORT=5432
FINERACT_DEFAULT_TENANTDB_PWD=***REDACTED***
FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC
FINERACT_DEFAULT_TENANTDB_UID=postgres
FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants

================================================================
## FINERACT IMAGE
================================================================
Image ID:
sha256:bddc1ceac127c242d12c805f62a1606ee826fd477bbc1aa418875284cc050f16

$ docker image inspect sha256:bddc1ceac127c242d12c805f62a1606ee826fd477bbc1aa418875284cc050f16 --format 
RepoTags={{json .RepoTags}}
RepoDigests={{json .RepoDigests}}
Created={{.Created}}
Architecture={{.Architecture}}
OS={{.Os}}


RepoTags=["apache/fineract:latest"]
RepoDigests=["apache/fineract@sha256:a8585c0e772c66da69a87cd636f20931f362b451662e767c2d0b2f6c71b892a4"]
Created=2026-08-14T16:04:56.935006279Z
Architecture=amd64
OS=linux


================================================================
## DOCKER IMAGE HISTORY
================================================================

$ docker history --no-trunc apache/fineract:latest
IMAGE                                                                     CREATED        CREATED BY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         SIZE      COMMENT
sha256:bddc1ceac127c242d12c805f62a1606ee826fd477bbc1aa418875284cc050f16   40 hours ago   jib-gradle-plugin:3.5.3                                                                                                                                                                                                                                                                                                                                                                                                                                                                            14.4kB    jvm arg files
<missing>                                                                 40 hours ago   jib-gradle-plugin:3.5.3                                                                                                                                                                                                                                                                                                                                                                                                                                                                            17.1MB    classes
<missing>                                                                 40 hours ago   jib-gradle-plugin:3.5.3                                                                                                                                                                                                                                                                                                                                                                                                                                                                            11.5MB    resources
<missing>                                                                 40 hours ago   jib-gradle-plugin:3.5.3                                                                                                                                                                                                                                                                                                                                                                                                                                                                            8.54MB    project dependencies
<missing>                                                                 40 hours ago   jib-gradle-plugin:3.5.3                                                                                                                                                                                                                                                                                                                                                                                                                                                                            213MB     dependencies
<missing>                                                                 3 weeks ago    ENV JAVA_HOME=/usr/lib/jvm/zulu21                                                                                                                                                                                                                                                                                                                                                                                                                                                                  0B        buildkit.dockerfile.v0
<missing>                                                                 3 weeks ago    RUN |1 ZULU_KEY_SHA256=6c6393d4755818a15cf055a5216cffa599f038cd508433faed2226925956509a /bin/sh -c set -ex &&     apk update && apk upgrade --no-cache &&     wget --quiet https://cdn.azul.com/public_keys/alpine-signing@azul.com-5d5dc44c.rsa.pub -P /etc/apk/keys/ &&     echo "${ZULU_KEY_SHA256}  /etc/apk/keys/alpine-signing@azul.com-5d5dc44c.rsa.pub" | sha256sum -c - &&     apk --repository https://repos.azul.com/zulu/alpine --no-cache add zulu21-jdk~=21.0.11 tzdata # buildkit   318MB     buildkit.dockerfile.v0
<missing>                                                                 3 weeks ago    ARG ZULU_KEY_SHA256=6c6393d4755818a15cf055a5216cffa599f038cd508433faed2226925956509a                                                                                                                                                                                                                                                                                                                                                                                                               0B        buildkit.dockerfile.v0
<missing>                                                                 3 weeks ago    ENV LANG=en_US.UTF-8                                                                                                                                                                                                                                                                                                                                                                                                                                                                               0B        buildkit.dockerfile.v0
<missing>                                                                 2 months ago   CMD ["/bin/sh"]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    0B        buildkit.dockerfile.v0
<missing>                                                                 2 months ago   ADD alpine-minirootfs-3.24.1-x86_64.tar.gz / # buildkit                                                                                                                                                                                                                                                                                                                                                                                                                                            8.42MB    buildkit.dockerfile.v0

================================================================
## FINERACT MOUNTS
================================================================
[]

================================================================
## FINERACT NETWORK
================================================================
{"fineract_default":{"IPAMConfig":null,"Links":null,"Aliases":["fineract","fineract"],"MacAddress":"","NetworkID":"50830222d28e7e309bad1ccfb737d9ac328ea703e57fcbf4a9b6eae11b494072","EndpointID":"","Gateway":"","IPAddress":"","IPPrefixLen":0,"IPv6Gateway":"","GlobalIPv6Address":"","GlobalIPv6PrefixLen":0,"DriverOpts":null,"DNSNames":["fineract","3eacd3cf56a2"]}}

================================================================
## DATABASE CONTAINER
================================================================

Name=/fineract-db
Image=postgres:17
ImageID=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632
Created=2026-08-16T03:28:10.977878297Z
Status=running
ExitCode=0
Started=2026-08-16T03:28:11.288243203Z
Finished=0001-01-01T00:00:00Z
RestartCount=0


Database environment:

GOSU_VERSION=1.19
LANG=en_US.utf8
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/lib/postgresql/17/bin
PGDATA=/var/lib/postgresql/data
PG_MAJOR=17
PG_VERSION=17.11-1.pgdg13+2
POSTGRES_DB=fineract_tenants
POSTGRES_PASSWORD=***REDACTED***
POSTGRES_USER=postgres

Database networks:
{"fineract_default":{"IPAMConfig":null,"Links":null,"Aliases":["fineract-db","fineract-db"],"MacAddress":"02:42:ac:19:00:02","NetworkID":"50830222d28e7e309bad1ccfb737d9ac328ea703e57fcbf4a9b6eae11b494072","EndpointID":"0ce06b3b242b536e323e17e866422ac370027cd07ef9da29c37f402430ff78ac","Gateway":"172.25.0.1","IPAddress":"172.25.0.2","IPPrefixLen":16,"IPv6Gateway":"","GlobalIPv6Address":"","GlobalIPv6PrefixLen":0,"DriverOpts":null,"DNSNames":["fineract-db","6862836913c6"]}}

================================================================
## DOCKER NETWORKS
================================================================

$ docker network ls
NETWORK ID     NAME                            DRIVER    SCOPE
f69607576ac0   banking_web3_stack_default      bridge    local
9f7af254a744   bridge                          bridge    local
5d470ef298e3   btcpayserver_default            bridge    local
d2de81f0485a   dashboard_default               bridge    local
fc084eca946e   financial-stack_fin-network     bridge    local
26841811eac8   fineract-net                    bridge    local
50830222d28e   fineract_default                bridge    local
1583f0135e58   host                            host      local
cea71609d05d   none                            null      local
350961202db4   oracle-forge_default            bridge    local
cac97158fcc7   testsystemoracleflash_default   bridge    local

$ docker network inspect fineract_default
[
    {
        "Name": "fineract_default",
        "Id": "50830222d28e7e309bad1ccfb737d9ac328ea703e57fcbf4a9b6eae11b494072",
        "Created": "2026-08-16T05:28:10.840432921+02:00",
        "Scope": "local",
        "Driver": "bridge",
        "EnableIPv6": false,
        "IPAM": {
            "Driver": "default",
            "Options": null,
            "Config": [
                {
                    "Subnet": "172.25.0.0/16",
                    "Gateway": "172.25.0.1"
                }
            ]
        },
        "Internal": false,
        "Attachable": false,
        "Ingress": false,
        "ConfigFrom": {
            "Network": ""
        },
        "ConfigOnly": false,
        "Containers": {
            "6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf": {
                "Name": "fineract-db",
                "EndpointID": "0ce06b3b242b536e323e17e866422ac370027cd07ef9da29c37f402430ff78ac",
                "MacAddress": "02:42:ac:19:00:02",
                "IPv4Address": "172.25.0.2/16",
                "IPv6Address": ""
            }
        },
        "Options": {},
        "Labels": {
            "com.docker.compose.network": "default",
            "com.docker.compose.project": "fineract",
            "com.docker.compose.version": "2.26.1"
        }
    }
]

================================================================
## DOCKER VOLUMES
================================================================

$ docker volume ls
DRIVER    VOLUME NAME
local     0f3392b069f2c8cdafd5d31be347bdb79c3181fe75b5950ef9ffe470b31ce3e8
local     1f98cb5ec14e1e8d0322915260c7e0dd76919a2eed451ebf39be80dd1fc8dbf6
local     2b0238a943deb7628a5b5c023fa061ba7e08f68cc8ffc7d170515b9d37e3cf50
local     2df8b852adef5da36ccdd79aae5f878b693ab16ffa53f563caf290d29701b4ae
local     3d7b40758d67cdc09054445d3e8b06344c8834cb8112e18fb16174bd975adf6e
local     3ff4f253387f2af1fc8c1396cff020b1f6a91c51e42b43781fd6d3e13f00ab33
local     4a7c5bdb2635b055432fd67de5853e9ff52a1f3a9284a26270b1a9fcc4e70863
local     5a17b91c41cf6f9811c19f5e9f14db098ed51ba03a84c27e09ac155f9d138d10
local     6c6d7672c83dc5b111cd55cd18bb9833ff9c5f1e0ae8da47205c77ef906891dc
local     7df13df3f1d91af36d81785f3f0fdc1021183ce7dfc34ea02aaa4d69dd4996ab
local     7e371bfbaeb4f8704e99264be0252033ff23532d8ede88e0024d103744a0a155
local     8bd23f072e28b88ac47f323088a7ae716a283f641f91e225c0507030cb882bfd
local     8dce2fa5a540de965049247893bd9d4d6ce77e45b624c374e032cf245ebe99fb
local     8e76dff9acfa0c2a24d4d059d48b749c88caf8646ed915f376bc11e73f9e1d29
local     09de1e214608708b664499a6e69f689261661b116987f38985661777a5b5cfe2
local     45a8db320edc0428a9e7925b19a56d1ddafc883e846cb4f9341917f1c29f4d29
local     56de7d3b4b4695f5a5b0e0d9866185fe6b62319e1b50c3f3a57ebcb1e030fc98
local     59d7c23bfdb9cad7e713d36e1546da5f4cbfbdb39b59c5d3823a01a530b3f8f9
local     62fab042cf36ab241d17cd1238d1d35e8b0cd47e5e1bf63326ade19373641867
local     83c336c591a5ba57466ad9b1504385b2d4aa305f5abb047a567cd70b2d0b2980
local     368fe540b476aa0db38a97da6624a1d5e1d523f46c8e30caa865b4f9bcb78a5b
local     612f891b822e3ebd55fc588f1c0e811d8d0c4afd7594a2449774ff2c60429cfc
local     671b7e8527bd7fcc5411d0da207fc19490db621855ff23f17575de882ca43aed
local     831af8153e1c2ef2e16cdc2feb2e27a19fc8ba6d595613ff8c95aac40c4f4187
local     937b264935e2865a8021998219cb544ca01ecab1fe7b2d685bc523552e662e70
local     945ff5477e68ce6272be980e150883d2f821616091471aa649bbc135fa492097
local     2190d7959e5742c27b7b171aa863cb440fb927ed63ab535f23308c76d96a0831
local     3182e045aafc7919e1b391d2fe8553d232c51e0ee2f409c9b8b1f9454178cd40
local     6984e4a4e246c962ffe674366b52ef43a2092005e9a6bad437b8299d0433e727
local     40716fd8415119d360b7c94c220fdb6a6e63c6dab4cac6606d914d5c608dcf99
local     53959d2476f4cd84f26711ae1d5d464996cc9e3b9022ba643f7f59c5b012a38a
local     92553f90cccbadb2776e4e84eb2588bb68ba08e4537b89c34906f7dca042b9e8
local     179171d5e8b0239f365a30034a6c767a4d1f0dbed8acbc9f1dde794018994e73
local     3981882b5784d4096969b89522b5fd1ff856b11d6a74b2221f425c5d155ab67e
local     a0403e3a5478ee1fc397ee2edb052fc9c4ec9b72bd8047a1e6be92566c1f24f9
local     a2734d42b819da36ecb6ca6533720fc33986ce165e1b508a442e3b43e6603576
local     aa14fe24a3c8cdb18961cda42f872e066030c8b7a38570864d8ab6114e29043c
local     b0d6b8965810e9f8c7a8ce7ff9afc1cb9158b8345dcc09fb4b92a3fb9f179aa4
local     b5e5bbe5c18cc6c373f57c8950edee9d1a2e45b626658fc9e6d70ef256f66841
local     b5fe146b558e5c84922e8dcb49c7bd38bcf1701fac07304be4f2c56270077acf
local     b42bf3ce9da448e511f110a93ce388d176cf027562352c00ace22143e049818f
local     banking_web3_stack_fineract_db_data
local     bc862654697b8e107b83e63689a7bd58d04565a84c02413f24f480f7f1865d6d
local     bf44aec6e84635083d7c8a3380d3f01b4e22282a0c78ea1e1ddda301bbedb5ff
local     btcpayserver_postgres_data
local     c615c3341773b5697b94378bae7f12c8aaa89ab8ed44cbb0c779f57e825c4d12
local     c684c79b9502464409cf9024c60aecd6e0043876951033efd3d91576c7fc616e
local     c794dbd2f5e62bc2c519fc298f79159a0d7c971d9a83c161a46097a3c7e0d0b7
local     d09b334fa11a000521ffcc4cec37b0c04013de9c8466a91c4df2fb948081b4f3
local     d35c66d757fd9a165f73627dbb71e819d71da448eee548296d0de2b6f973605d
local     dce492c423fadb6b1526a07b1e26d60827457b13d6e630b7db8b74ade594a224
local     e2a021e4399347ca8401a651f2da5bd0455ba5a1bb93fb20629cc3f4db3fe7e4
local     e4e1e4247a2336a13202099857b55fa370a3336f2669c76566fd0ca61ff77483
local     e68d958926b7b765b8cb0e2236c840ce5f01a7d8ef8835e0bed8c676bc327df0
local     e35710bb7d5b411d98a95d87df781a739f20b7cccc5cd969c4d3c28c308b8f19
local     ef096c57dad81786e828a8f37aaec7c17571f6d3f3a584b36be02c212e35b90a
local     f8a1709067e3b64fdf237c508ec5d83396838adbef2be77b20ac8376ba55a002
local     f99b5fc0573591990efefff2a883e80fe18fa01f8caa4fc4d40c0ae7fe475220
local     f293333ab71f2c303eedbe85cd377c7644de1fe3becc8e88afb103e4077e3654
local     f5865117225e868aad271db2cce59c2ae4516e10145760dd18c11ce6c3a45999
local     financial-stack_grafana-data
local     financial-stack_prometheus-data
local     financial-stack_redpanda-data
local     financial-stack_vault-data
local     fineract_db_data
local     fineract_fineract_db_data
local     fineract_fineract_postgres_data
local     minikube
local     open-webui-data
local     portainer_data
local     qdrant-data
local     searxng-data
local     testsystemoracleflash_grafana-data
local     testsystemoracleflash_k3s-data
local     testsystemoracleflash_pg-data
local     testsystemoracleflash_redis-data
local     uptime-kuma
local     vaultwarden-data
local     zeus-qdrant
local     zeus-searxng
local     zeus-webui

$ docker volume inspect fineract_fineract_postgres_data
[
    {
        "CreatedAt": "2026-08-16T05:28:10+02:00",
        "Driver": "local",
        "Labels": {
            "com.docker.compose.project": "fineract",
            "com.docker.compose.version": "2.26.1",
            "com.docker.compose.volume": "fineract_postgres_data"
        },
        "Mountpoint": "/var/lib/docker/volumes/fineract_fineract_postgres_data/_data",
        "Name": "fineract_fineract_postgres_data",
        "Options": null,
        "Scope": "local"
    }
]

================================================================
## HOST NETWORK INTERFACES
================================================================

$ ip -br addr
lo               UNKNOWN        127.0.0.1/8 ::1/128 
enp129s0         DOWN           
wlo1             UP             10.163.181.25/24 fe80::3f3c:5a92:a338:12ef/64 
virbr0           DOWN           192.168.122.1/24 
virbr1           DOWN           10.0.2.1/24 
virbr-lab        DOWN           192.168.100.1/24 
virbr2           DOWN           10.152.152.10/18 
docker0          UP             172.17.0.1/16 fe80::42:53ff:fe3c:dfcc/64 
br-fc084eca946e  DOWN           172.18.0.1/16 
veth91a6e55@if10 UP             fe80::7097:73ff:fe6a:57c1/64 
vethb8e689c@if12 UP             fe80::38f1:63ff:fec7:7454/64 
veth9a9dd81@if14 UP             fe80::4489:ecff:fedd:c801/64 
veth4fa1b2f@if18 UP             fe80::34dd:acff:fe31:3756/64 
vethca96e11@if22 UP             fe80::e0b7:5aff:fe1c:c556/64 
veth1961698@if24 UP             fe80::d00a:e5ff:fe19:7db3/64 
br-cac97158fcc7  UP             172.22.0.1/16 fe80::42:bff:fe21:18e6/64 
veth43ffe83@if89 UP             fe80::445a:e6ff:fe74:456c/64 
vethe5d39d6@if93 UP             fe80::8c84:92ff:fe34:5049/64 
vethb2f589e@if95 UP             fe80::1c3c:7cff:fecc:d9c7/64 
veth3a8f2dc@if97 UP             fe80::8ce7:70ff:fed8:3d1/64 
vethf04576e@if99 UP             fe80::b87a:ddff:fea2:87e9/64 
br-350961202db4  DOWN           172.23.0.1/16 
br-5d470ef298e3  UP             172.26.0.1/16 fe80::42:71ff:fe6f:848a/64 
veth1748100@if127 UP             fe80::6869:3aff:fed4:c2f7/64 
veth7fa8778@if129 UP             fe80::e4bc:4fff:fe1a:4e4b/64 
vethb0fb2fa@if133 UP             fe80::6847:f7ff:fedd:b122/64 
br-d2de81f0485a  UP             172.31.0.1/16 fe80::42:4ff:fe1d:6aa6/64 
vethd133d21@if598 UP             fe80::500d:bdff:fefc:3e8c/64 
vethaeb9504@if826 UP             fe80::487c:95ff:fe32:5908/64 
br-26841811eac8  DOWN           192.168.208.1/20 fe80::42:23ff:fe63:8d8a/64 
ipv6leakintrf0   UNKNOWN        fdeb:446c:912d:8da::/64 fe80::4d34:1e01:fb6d:32e6/64 
veth4e50eee@if1379 UP             fe80::f039:e2ff:fe52:384e/64 
br-f69607576ac0  DOWN           172.21.0.1/16 
proton0          UNKNOWN        10.2.0.2/32 2a07:b944::2:2/128 fe80::b79b:ee76:3c47:37cb/64 
br-50830222d28e  UP             172.25.0.1/16 fe80::42:42ff:feab:bef9/64 
veth9e679b1@if4930 UP             fe80::f496:6aff:fe9c:f8fe/64 

================================================================
## HOST ROUTES
================================================================

$ ip route
default via 10.163.181.195 dev wlo1 proto dhcp src 10.163.181.25 metric 600 
10.0.2.0/24 dev virbr1 proto kernel scope link src 10.0.2.1 linkdown 
10.152.128.0/18 dev virbr2 proto kernel scope link src 10.152.152.10 linkdown 
10.163.181.0/24 dev wlo1 proto kernel scope link src 10.163.181.25 metric 600 
172.17.0.0/16 dev docker0 proto kernel scope link src 172.17.0.1 
172.18.0.0/16 dev br-fc084eca946e proto kernel scope link src 172.18.0.1 linkdown 
172.21.0.0/16 dev br-f69607576ac0 proto kernel scope link src 172.21.0.1 linkdown 
172.22.0.0/16 dev br-cac97158fcc7 proto kernel scope link src 172.22.0.1 
172.23.0.0/16 dev br-350961202db4 proto kernel scope link src 172.23.0.1 linkdown 
172.25.0.0/16 dev br-50830222d28e proto kernel scope link src 172.25.0.1 
172.26.0.0/16 dev br-5d470ef298e3 proto kernel scope link src 172.26.0.1 
172.31.0.0/16 dev br-d2de81f0485a proto kernel scope link src 172.31.0.1 
192.168.100.0/24 dev virbr-lab proto kernel scope link src 192.168.100.1 linkdown 
192.168.122.0/24 dev virbr0 proto kernel scope link src 192.168.122.1 linkdown 
192.168.208.0/20 dev br-26841811eac8 proto kernel scope link src 192.168.208.1 linkdown 

================================================================
## HOST ROUTE TO DATABASE PORT
================================================================

$ ip route get 127.0.0.1
local 127.0.0.1 dev lo table local src 127.0.0.1 uid 1000 
    cache <local> 

================================================================
## HOST LISTENING PORTS
================================================================

$ ss -lntp
State  Recv-Q Send-Q Local Address:Port  Peer Address:PortProcess                                      
LISTEN 0      4096         0.0.0.0:49392      0.0.0.0:*                                                
LISTEN 0      32          10.0.2.1:53         0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:3002       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:3001       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:3000       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:3005       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:51235      0.0.0.0:*                                                
LISTEN 0      32     192.168.100.1:53         0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:9050       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:5433       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:5432       0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:43491      0.0.0.0:*    users:(("language_server",pid=283134,fd=20))
LISTEN 0      4096         0.0.0.0:8080       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:8086       0.0.0.0:*                                                
LISTEN 0      2048         0.0.0.0:8085       0.0.0.0:*    users:(("python3",pid=1529,fd=6))           
LISTEN 0      511        127.0.0.1:43165      0.0.0.0:*    users:(("antigravity",pid=859944,fd=69))    
LISTEN 0      4096         0.0.0.0:8000       0.0.0.0:*                                                
LISTEN 0      511        127.0.0.1:44407      0.0.0.0:*    users:(("antigravity",pid=283026,fd=83))    
LISTEN 0      4096       127.0.0.1:44113      0.0.0.0:*    users:(("language_server",pid=863633,fd=8)) 
LISTEN 0      4096       127.0.0.1:11434      0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:6380       0.0.0.0:*                                                
LISTEN 0      128          0.0.0.0:6334       0.0.0.0:*                                                
LISTEN 0      1024         0.0.0.0:6333       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:6443       0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:37173      0.0.0.0:*    users:(("language_server",pid=283134,fd=17))
LISTEN 0      32     192.168.122.1:53         0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:9443       0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:5005       0.0.0.0:*                                                
LISTEN 0      128          0.0.0.0:25672      0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:8812       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:9090       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:9000       0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:38733      0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:6006       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:8545       0.0.0.0:*                                                
LISTEN 0      4096         0.0.0.0:8501       0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:38953      0.0.0.0:*    users:(("language_server",pid=863633,fd=9)) 
LISTEN 0      511        127.0.0.1:39759      0.0.0.0:*    users:(("codium",pid=859992,fd=47))         
LISTEN 0      20         127.0.0.1:25         0.0.0.0:*                                                
LISTEN 0      16         127.0.0.1:53         0.0.0.0:*                                                
LISTEN 0      4096       127.0.2.1:53         0.0.0.0:*                                                
LISTEN 0      4096       127.0.0.1:33621      0.0.0.0:*    users:(("language_server",pid=863633,fd=16))
LISTEN 0      4096       127.0.0.1:631        0.0.0.0:*                                                
LISTEN 0      32     10.152.152.10:53         0.0.0.0:*                                                
LISTEN 0      511        127.0.0.1:35263      0.0.0.0:*    users:(("antigravity",pid=283026,fd=82))    
LISTEN 0      80         127.0.0.1:3306       0.0.0.0:*                                                
LISTEN 0      4096            [::]:49392         [::]:*                                                
LISTEN 0      4096            [::]:3002          [::]:*                                                
LISTEN 0      4096            [::]:3001          [::]:*                                                
LISTEN 0      4096            [::]:3000          [::]:*                                                
LISTEN 0      4096            [::]:3005          [::]:*                                                
LISTEN 0      128                *:5672             *:*                                                
LISTEN 0      4096               *:5201             *:*                                                
LISTEN 0      4096            [::]:5433          [::]:*                                                
LISTEN 0      4096            [::]:5432          [::]:*                                                
LISTEN 0      4096           [::1]:631           [::]:*                                                
LISTEN 0      16             [::1]:53            [::]:*                                                
LISTEN 0      20             [::1]:25            [::]:*                                                
LISTEN 0      4096               *:4369             *:*                                                
LISTEN 0      4096            [::]:8080          [::]:*                                                
LISTEN 0      4096            [::]:8086          [::]:*                                                
LISTEN 0      4096            [::]:8000          [::]:*                                                
LISTEN 0      4096            [::]:6380          [::]:*                                                
LISTEN 0      4096            [::]:6443          [::]:*                                                
LISTEN 0      4096            [::]:9443          [::]:*                                                
LISTEN 0      4096            [::]:8812          [::]:*                                                
LISTEN 0      4096            [::]:9090          [::]:*                                                
LISTEN 0      4096               *:9100             *:*                                                
LISTEN 0      4096            [::]:9000          [::]:*                                                
LISTEN 0      4096            [::]:8545          [::]:*                                                
LISTEN 0      4096            [::]:8501          [::]:*                                                

================================================================
## FINERACT DNS
================================================================
DNS lookup failed or container unavailable

================================================================
## DATABASE DNS
================================================================

$ docker exec fineract getent hosts fineract-db
Error response from daemon: container 3eacd3cf56a23f9629c1b7805f96c1e4f51afaddf9ceaec07677d986113877a1 is not running

================================================================
## DATABASE TCP 5432
================================================================
nc unavailable or TCP test failed

$ docker exec fineract sh -c cat /dev/tcp/fineract-db/5432 >/dev/null 2>&1
Error response from daemon: container 3eacd3cf56a23f9629c1b7805f96c1e4f51afaddf9ceaec07677d986113877a1 is not running

================================================================
## DATABASE HEALTHCHECK
================================================================

$ docker inspect fineract-db --format {{json .State.Health}}
{"Status":"healthy","FailingStreak":0,"Log":[{"Start":"2026-08-16T10:09:44.466083444+02:00","End":"2026-08-16T10:09:44.550958504+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:49.55206051+02:00","End":"2026-08-16T10:09:49.636611436+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:54.637453767+02:00","End":"2026-08-16T10:09:54.729532249+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:59.730541145+02:00","End":"2026-08-16T10:09:59.837329003+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:10:04.83780125+02:00","End":"2026-08-16T10:10:04.928101532+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"}]}

================================================================
## POSTGRES VERSION
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT version();
                                                       version                                                        
----------------------------------------------------------------------------------------------------------------------
 PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
(1 row)


================================================================
## DATABASE IDENTITY
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT current_database(), current_user, inet_server_addr(), inet_server_port();
 current_database | current_user | inet_server_addr | inet_server_port 
------------------+--------------+------------------+------------------
 fineract_tenants | postgres     |                  |                 
(1 row)


================================================================
## DATABASES
================================================================

$ docker exec fineract-db psql -U postgres -d postgres -c \l
                                                        List of databases
       Name       |  Owner   | Encoding | Locale Provider |  Collate   |   Ctype    | Locale | ICU Rules |   Access privileges   
------------------+----------+----------+-----------------+------------+------------+--------+-----------+-----------------------
 fineract_tenants | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
 postgres         | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
 template0        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
 template1        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
(4 rows)


================================================================
## DATABASE USERS
================================================================

$ docker exec fineract-db psql -U postgres -d postgres -c \du
                             List of roles
 Role name |                         Attributes                         
-----------+------------------------------------------------------------
 postgres  | Superuser, Create role, Create DB, Replication, Bypass RLS


================================================================
## DATABASE SCHEMAS
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c \dn
      List of schemas
  Name  |       Owner       
--------+-------------------
 public | pg_database_owner
(1 row)


================================================================
## DATABASE TABLE COUNT
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
SELECT count(*)
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog','information_schema');

 count 
-------
     0
(1 row)


================================================================
## FLYWAY TABLES
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%flyway%'
   OR lower(table_name) LIKE '%schema_history%';

 table_schema | table_name 
--------------+------------
(0 rows)


================================================================
## FINERACT TABLES
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%tenant%'
   OR lower(table_name) LIKE '%client%'
   OR lower(table_name) LIKE '%loan%'
   OR lower(table_name) LIKE '%user%'
ORDER BY table_schema, table_name;

    table_schema    |         table_name          
--------------------+-----------------------------
 information_schema | _pg_user_mappings
 information_schema | user_defined_types
 information_schema | user_mapping_options
 information_schema | user_mappings
 pg_catalog         | pg_stat_user_functions
 pg_catalog         | pg_stat_user_indexes
 pg_catalog         | pg_stat_user_tables
 pg_catalog         | pg_stat_xact_user_functions
 pg_catalog         | pg_stat_xact_user_tables
 pg_catalog         | pg_statio_user_indexes
 pg_catalog         | pg_statio_user_sequences
 pg_catalog         | pg_statio_user_tables
 pg_catalog         | pg_user
 pg_catalog         | pg_user_mapping
 pg_catalog         | pg_user_mappings
(15 rows)


================================================================
## POSTGRES CONNECTIONS
================================================================

$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
SELECT
    usename,
    application_name,
    client_addr,
    state,
    count(*)
FROM pg_stat_activity
GROUP BY usename, application_name, client_addr, state
ORDER BY usename, application_name;

 usename  | application_name | client_addr | state  | count 
----------+------------------+-------------+--------+-------
 postgres |                  |             |        |     1
 postgres | psql             |             | active |     1
          |                  |             |        |     4
(3 rows)


================================================================
## FINERACT LOGS - LAST 500 LINES
================================================================
2026-08-16T03:33:20.543041550Z 03:33:20,542 |-WARN in ch.qos.logback.core.joran.action.ConversionRuleAction - [converterClass] attribute is deprecated and replaced by [class]. See element [conversionRule] near line 30
2026-08-16T03:33:20.576319525Z 03:33:20,576 |-WARN in ch.qos.logback.core.model.processor.conditional.IfModelHandler - The 'condition' attribute in <if> element is deprecated and slated for removal. Use <condition> element instead.
2026-08-16T03:33:20.576363574Z 03:33:20,576 |-WARN in ch.qos.logback.core.model.processor.conditional.IfModelHandler - See also https://logback.qos.ch/codes.html#conditionAttributeDeprecation
2026-08-16T03:33:20.778631572Z 
2026-08-16T03:33:20.778664133Z     _                     _            _____ _                           _
2026-08-16T03:33:20.778666492Z    / \   _ __   __ _  ___| |__   ___  |  ___(_)_ __   ___ _ __ __ _  ___| |_
2026-08-16T03:33:20.778668251Z   / _ \ | '_ \ / _` |/ __| '_ \ / _ \ | |_  | | '_ \ / _ \ '__/ _` |/ __| __|
2026-08-16T03:33:20.778669977Z  / ___ \| |_) | (_| | (__| | | |  __/ |  _| | | | | |  __/ | | (_| | (__| |_
2026-08-16T03:33:20.778671696Z /_/   \_\ .__/ \__,_|\___|_| |_|\___| |_|   |_|_| |_|\___|_|  \__,_|\___|\__|
2026-08-16T03:33:20.778673730Z         |_|
2026-08-16T03:33:20.778675354Z 
2026-08-16T03:33:20.778676926Z (c) 2015-2024 Apache Fineract (https://fineract.apache.org)
2026-08-16T03:33:20.778678426Z 
2026-08-16T03:33:20.778679829Z Powered by Spring Boot 3.5.15
2026-08-16T03:33:20.778681267Z 
2026-08-16T03:33:20.778682622Z 
2026-08-16T03:33:20.833230277Z 2026-08-16 03:33:20.832 - INFO 1  [      no-tenant] --- [           main] org.apache.fineract.ServerApplication    : Starting ServerApplication using Java 21.0.11 with PID 1 (/app/classes started by nobody in /)
2026-08-16T03:33:20.833751371Z 2026-08-16 03:33:20.833 - INFO 1  [      no-tenant] --- [           main] org.apache.fineract.ServerApplication    : No active profile set, falling back to 1 default profile: "default"
2026-08-16T03:33:24.309960485Z 2026-08-16 03:33:24.309 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Multiple Spring Data modules found, entering strict repository configuration mode
2026-08-16T03:33:24.310096505Z 2026-08-16 03:33:24.310 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JDBC repositories in DEFAULT mode.
2026-08-16T03:33:24.427234277Z 2026-08-16 03:33:24.426 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 109 ms. Found 3 JDBC repository interfaces.
2026-08-16T03:33:24.502653830Z 2026-08-16 03:33:24.502 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Multiple Spring Data modules found, entering strict repository configuration mode
2026-08-16T03:33:24.502680557Z 2026-08-16 03:33:24.502 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JPA repositories in DEFAULT mode.
2026-08-16T03:33:25.242534358Z 2026-08-16 03:33:25.242 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 737 ms. Found 196 JPA repository interfaces.
2026-08-16T03:33:25.247969283Z 2026-08-16 03:33:25.247 - INFO 1  [      no-tenant] --- [           main] o.s.b.f.s.DefaultListableBeanFactory     : Overriding bean definition for bean 'jpaAuditingHandler' with a different definition: replacing [Root bean: class=org.springframework.data.auditing.AuditingHandler; scope=; abstract=false; lazyInit=null; autowireMode=2; dependencyCheck=0; autowireCandidate=true; primary=false; fallback=false; factoryBeanName=null; factoryMethodName=from; initMethodNames=null; destroyMethodNames=null] with [Root bean: class=org.apache.fineract.infrastructure.core.auditing.CustomAuditingHandler; scope=prototype; abstract=false; lazyInit=null; autowireMode=0; dependencyCheck=0; autowireCandidate=true; primary=false; fallback=false; factoryBeanName=null; factoryMethodName=null; initMethodNames=null; destroyMethodNames=null]
2026-08-16T03:33:25.284059329Z 2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobRepository already defined in the application context, skipping the registration of a jobRepository
2026-08-16T03:33:25.284090898Z 2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobExplorer already defined in the application context, skipping the registration of a jobExplorer
2026-08-16T03:33:25.284094689Z 2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobLauncher already defined in the application context, skipping the registration of a jobLauncher
2026-08-16T03:33:25.287310195Z 2026-08-16 03:33:25.286 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Finished Spring Batch infrastructure beans configuration in 4 ms.
2026-08-16T03:33:27.009772611Z 2026-08-16 03:33:27.008 - INFO 1  [      no-tenant] --- [           main] faultConfiguringBeanFactoryPostProcessor : No bean named 'errorChannel' has been explicitly defined. Therefore, a default PublishSubscribeChannel will be created.
2026-08-16T03:33:27.015571258Z 2026-08-16 03:33:27.014 - INFO 1  [      no-tenant] --- [           main] faultConfiguringBeanFactoryPostProcessor : No bean named 'integrationHeaderChannelRegistry' has been explicitly defined. Therefore, a default DefaultHeaderChannelRegistry will be created.
2026-08-16T03:33:27.958235236Z 2026-08-16 03:33:27.957 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'fineract-org.apache.fineract.infrastructure.core.config.FineractProperties' of type [org.apache.fineract.infrastructure.core.config.FineractProperties] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:27.967548385Z 2026-08-16 03:33:27.967 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'cacheConfig' of type [org.apache.fineract.infrastructure.core.config.cache.CacheConfig$$SpringCGLIB$$0] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.470465970Z 2026-08-16 03:33:29.467 - WARN 1  [      no-tenant] --- [nPool-worker-19] org.reflections.Reflections              : could not create Vfs.Dir from url. ignoring the exception and continuing
2026-08-16T03:33:29.470502378Z 
2026-08-16T03:33:29.470506891Z org.reflections.ReflectionsException: could not create Vfs.Dir from url, no matching UrlType was found [file:/app/plugins/*]
2026-08-16T03:33:29.470510473Z either use fromURL(final URL url, final List<UrlType> urlTypes) or use the static setDefaultURLTypes(final List<UrlType> urlTypes) or addDefaultURLTypes(UrlType urlType) with your specialized UrlType.
2026-08-16T03:33:29.470513739Z 	at org.reflections.vfs.Vfs.fromURL(Vfs.java:113)
2026-08-16T03:33:29.470516323Z 	at org.reflections.vfs.Vfs.fromURL(Vfs.java:95)
2026-08-16T03:33:29.470518938Z 	at org.reflections.Reflections.lambda$scan$2(Reflections.java:176)
2026-08-16T03:33:29.470521496Z 	at java.base/java.util.stream.ForEachOps$ForEachOp$OfRef.accept(ForEachOps.java:184)
2026-08-16T03:33:29.470524012Z 	at java.base/java.util.HashMap$KeySpliterator.forEachRemaining(HashMap.java:1715)
2026-08-16T03:33:29.470526650Z 	at java.base/java.util.stream.AbstractPipeline.copyInto(AbstractPipeline.java:509)
2026-08-16T03:33:29.470529340Z 	at java.base/java.util.stream.ForEachOps$ForEachTask.compute(ForEachOps.java:291)
2026-08-16T03:33:29.470531846Z 	at java.base/java.util.concurrent.CountedCompleter.exec(CountedCompleter.java:754)
2026-08-16T03:33:29.470534318Z 	at java.base/java.util.concurrent.ForkJoinTask.doExec(ForkJoinTask.java:387)
2026-08-16T03:33:29.470536891Z 	at java.base/java.util.concurrent.ForkJoinPool$WorkQueue.topLevelExec(ForkJoinPool.java:1312)
2026-08-16T03:33:29.470539379Z 	at java.base/java.util.concurrent.ForkJoinPool.scan(ForkJoinPool.java:1843)
2026-08-16T03:33:29.470541850Z 	at java.base/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1808)
2026-08-16T03:33:29.470544449Z 	at java.base/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:188)
2026-08-16T03:33:29.470547787Z 
2026-08-16T03:33:29.647992801Z 2026-08-16 03:33:29.647 - INFO 1  [      no-tenant] --- [           main] org.reflections.Reflections              : Reflections took 1495 ms to scan 369 urls, producing 728 keys and 92133 values
2026-08-16T03:33:29.729601981Z 2026-08-16 03:33:29.728 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=codes
2026-08-16T03:33:29.731557505Z 2026-08-16 03:33:29.731 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'codes' created in EhcacheManager.
2026-08-16T03:33:29.734123986Z 2026-08-16 03:33:29.733 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=calendarInstances
2026-08-16T03:33:29.734871304Z 2026-08-16 03:33:29.734 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'calendarInstances' created in EhcacheManager.
2026-08-16T03:33:29.736184509Z 2026-08-16 03:33:29.736 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=code_values
2026-08-16T03:33:29.736286202Z 2026-08-16 03:33:29.736 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'code_values' created in EhcacheManager.
2026-08-16T03:33:29.738028069Z 2026-08-16 03:33:29.737 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tellers
2026-08-16T03:33:29.738151236Z 2026-08-16 03:33:29.738 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tellers' created in EhcacheManager.
2026-08-16T03:33:29.739642178Z 2026-08-16 03:33:29.739 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=officesForDropdown
2026-08-16T03:33:29.739735009Z 2026-08-16 03:33:29.739 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'officesForDropdown' created in EhcacheManager.
2026-08-16T03:33:29.741179928Z 2026-08-16 03:33:29.741 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=offices
2026-08-16T03:33:29.741277932Z 2026-08-16 03:33:29.741 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'offices' created in EhcacheManager.
2026-08-16T03:33:29.742945398Z 2026-08-16 03:33:29.742 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=userTFAccessToken
2026-08-16T03:33:29.743094274Z 2026-08-16 03:33:29.743 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'userTFAccessToken' created in EhcacheManager.
2026-08-16T03:33:29.744659739Z 2026-08-16 03:33:29.744 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=officesById
2026-08-16T03:33:29.744759141Z 2026-08-16 03:33:29.744 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'officesById' created in EhcacheManager.
2026-08-16T03:33:29.746341622Z 2026-08-16 03:33:29.746 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=payment_types
2026-08-16T03:33:29.746427730Z 2026-08-16 03:33:29.746 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'payment_types' created in EhcacheManager.
2026-08-16T03:33:29.748096600Z 2026-08-16 03:33:29.747 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=usersByUsername
2026-08-16T03:33:29.748201645Z 2026-08-16 03:33:29.748 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'usersByUsername' created in EhcacheManager.
2026-08-16T03:33:29.750081451Z 2026-08-16 03:33:29.749 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=externalEventConfigurationByType
2026-08-16T03:33:29.750191480Z 2026-08-16 03:33:29.750 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'externalEventConfigurationByType' created in EhcacheManager.
2026-08-16T03:33:29.751794791Z 2026-08-16 03:33:29.751 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=externalAssetOwnerLoanProductAttributes
2026-08-16T03:33:29.751807556Z 2026-08-16 03:33:29.751 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'externalAssetOwnerLoanProductAttributes' created in EhcacheManager.
2026-08-16T03:33:29.752527029Z 2026-08-16 03:33:29.752 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=users
2026-08-16T03:33:29.752601849Z 2026-08-16 03:33:29.752 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'users' created in EhcacheManager.
2026-08-16T03:33:29.754256377Z 2026-08-16 03:33:29.753 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=charges
2026-08-16T03:33:29.754272378Z 2026-08-16 03:33:29.753 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'charges' created in EhcacheManager.
2026-08-16T03:33:29.755396426Z 2026-08-16 03:33:29.755 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tenantsById
2026-08-16T03:33:29.755478736Z 2026-08-16 03:33:29.755 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tenantsById' created in EhcacheManager.
2026-08-16T03:33:29.756602581Z 2026-08-16 03:33:29.756 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=paymentTypesWithCode
2026-08-16T03:33:29.756675275Z 2026-08-16 03:33:29.756 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'paymentTypesWithCode' created in EhcacheManager.
2026-08-16T03:33:29.757843706Z 2026-08-16 03:33:29.757 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=funds
2026-08-16T03:33:29.757932047Z 2026-08-16 03:33:29.757 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'funds' created in EhcacheManager.
2026-08-16T03:33:29.759080931Z 2026-08-16 03:33:29.758 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tfConfig
2026-08-16T03:33:29.759180801Z 2026-08-16 03:33:29.759 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tfConfig' created in EhcacheManager.
2026-08-16T03:33:29.760542738Z 2026-08-16 03:33:29.760 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=hooks
2026-08-16T03:33:29.760558869Z 2026-08-16 03:33:29.760 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'hooks' created in EhcacheManager.
2026-08-16T03:33:29.761446965Z 2026-08-16 03:33:29.761 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=configByName
2026-08-16T03:33:29.761529533Z 2026-08-16 03:33:29.761 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'configByName' created in EhcacheManager.
2026-08-16T03:33:29.762593693Z 2026-08-16 03:33:29.762 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=currencies
2026-08-16T03:33:29.762657938Z 2026-08-16 03:33:29.762 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'currencies' created in EhcacheManager.
2026-08-16T03:33:29.764648264Z 2026-08-16 03:33:29.764 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'ehCacheManager' of type [org.springframework.cache.jcache.JCacheCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.774867648Z 2026-08-16 03:33:29.774 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'defaultCacheManager' of type [org.apache.fineract.infrastructure.core.config.cache.TransactionBoundCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.777938399Z 2026-08-16 03:33:29.777 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'runtimeDelegatingCacheManager' of type [org.apache.fineract.infrastructure.cache.service.RuntimeDelegatingCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.780730161Z 2026-08-16 03:33:29.780 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'platformCacheConfiguration' of type [org.apache.fineract.infrastructure.cache.PlatformCacheConfiguration$$SpringCGLIB$$0] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.809149850Z 2026-08-16 03:33:29.808 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'samplingConfiguration' of type [org.apache.fineract.infrastructure.core.diagnostics.performance.sampling.core.SamplingConfiguration] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:29.812793145Z 2026-08-16 03:33:29.812 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'samplingServiceFactory' of type [org.apache.fineract.infrastructure.core.diagnostics.performance.sampling.core.SamplingServiceFactory] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16T03:33:30.349513812Z 2026-08-16 03:33:30.348 - INFO 1  [      no-tenant] --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat initialized with port 8443 (https)
2026-08-16T03:33:30.363782172Z 2026-08-16 03:33:30.362 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardService   : Starting service [Tomcat]
2026-08-16T03:33:30.363813717Z 2026-08-16 03:33:30.363 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardEngine    : Starting Servlet engine: [Apache Tomcat/10.1.55]
2026-08-16T03:33:30.470384787Z 2026-08-16 03:33:30.469 - INFO 1  [      no-tenant] --- [           main] o.a.c.c.C.[.[.[/fineract-provider]       : Initializing Spring embedded WebApplicationContext
2026-08-16T03:33:30.470996233Z 2026-08-16 03:33:30.470 - INFO 1  [      no-tenant] --- [           main] w.s.c.ServletWebServerApplicationContext : Root WebApplicationContext: initialization completed in 9622 ms
2026-08-16T03:33:30.830860808Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : Upgrading tenant store DB at fineract-db:5432
2026-08-16T03:33:30.830913984Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
2026-08-16T03:33:30.830918386Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.password: ****
2026-08-16T03:33:30.830921153Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.parameters: 
2026-08-16T03:33:30.830924154Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.timezone: UTC
2026-08-16T03:33:30.830926414Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.description: Default Demo Tenant
2026-08-16T03:33:30.830929017Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.identifier: default
2026-08-16T03:33:30.830936507Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.name: fineract_default
2026-08-16T03:33:30.830939140Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - liquibase.analytics.enabled: false
2026-08-16T03:33:30.839191366Z 2026-08-16 03:33:30.838 - INFO 1  [      no-tenant] --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Starting...
2026-08-16T03:33:31.985874812Z 2026-08-16 03:33:31.985 -ERROR 1  [      no-tenant] --- [           main] o.s.b.web.embedded.tomcat.TomcatStarter  : Error starting Tomcat context. Exception: org.springframework.beans.factory.UnsatisfiedDependencyException. Message: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
2026-08-16T03:33:32.011625872Z 2026-08-16 03:33:32.011 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardService   : Stopping service [Tomcat]
2026-08-16T03:33:32.018581509Z 2026-08-16 03:33:32.018 - WARN 1  [      no-tenant] --- [           main] ConfigServletWebServerApplicationContext : Exception encountered during context initialization - cancelling refresh attempt: org.springframework.context.ApplicationContextException: Unable to start web server
2026-08-16T03:33:32.042608254Z 2026-08-16 03:33:32.041 - INFO 1  [      no-tenant] --- [           main] .s.b.a.l.ConditionEvaluationReportLogger : 
2026-08-16T03:33:32.042639973Z 
2026-08-16T03:33:32.042644664Z Error starting ApplicationContext. To display the condition evaluation report re-run your application with 'debug' enabled.
2026-08-16T03:33:32.057748657Z 2026-08-16 03:33:32.055 -ERROR 1  [      no-tenant] --- [           main] o.s.boot.SpringApplication               : Application run failed
2026-08-16T03:33:32.057782482Z 
2026-08-16T03:33:32.057786757Z org.springframework.context.ApplicationContextException: Unable to start web server
2026-08-16T03:33:32.057811947Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.onRefresh(ServletWebServerApplicationContext.java:170)
2026-08-16T03:33:32.057816003Z 	at org.springframework.context.support.AbstractApplicationContext.refresh(AbstractApplicationContext.java:622)
2026-08-16T03:33:32.057818891Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.refresh(ServletWebServerApplicationContext.java:146)
2026-08-16T03:33:32.057821639Z 	at org.springframework.boot.SpringApplication.refresh(SpringApplication.java:752)
2026-08-16T03:33:32.057824365Z 	at org.springframework.boot.SpringApplication.refreshContext(SpringApplication.java:439)
2026-08-16T03:33:32.057827009Z 	at org.springframework.boot.SpringApplication.run(SpringApplication.java:318)
2026-08-16T03:33:32.057829607Z 	at org.springframework.boot.builder.SpringApplicationBuilder.run(SpringApplicationBuilder.java:149)
2026-08-16T03:33:32.057832250Z 	at org.apache.fineract.ServerApplication.main(ServerApplication.java:57)
2026-08-16T03:33:32.057834855Z Caused by: org.springframework.boot.web.server.WebServerException: Unable to start embedded Tomcat
2026-08-16T03:33:32.057837377Z 	at org.springframework.boot.web.embedded.tomcat.TomcatWebServer.initialize(TomcatWebServer.java:147)
2026-08-16T03:33:32.057840053Z 	at org.springframework.boot.web.embedded.tomcat.TomcatWebServer.<init>(TomcatWebServer.java:107)
2026-08-16T03:33:32.057842803Z 	at org.springframework.boot.web.embedded.tomcat.TomcatServletWebServerFactory.getTomcatWebServer(TomcatServletWebServerFactory.java:517)
2026-08-16T03:33:32.057845529Z 	at org.springframework.boot.web.embedded.tomcat.TomcatServletWebServerFactory.getWebServer(TomcatServletWebServerFactory.java:219)
2026-08-16T03:33:32.057848243Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.createWebServer(ServletWebServerApplicationContext.java:193)
2026-08-16T03:33:32.057850903Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.onRefresh(ServletWebServerApplicationContext.java:167)
2026-08-16T03:33:32.057853579Z 	... 7 common frames omitted
2026-08-16T03:33:32.057857439Z Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
2026-08-16T03:33:32.057860615Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:804)
2026-08-16T03:33:32.057863280Z 	at org.springframework.beans.factory.support.ConstructorResolver.autowireConstructor(ConstructorResolver.java:240)
2026-08-16T03:33:32.057866025Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.autowireConstructor(AbstractAutowireCapableBeanFactory.java:1393)
2026-08-16T03:33:32.057868813Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1230)
2026-08-16T03:33:32.057876090Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.057879148Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.057881723Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.057884217Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.057886676Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.057889059Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.057891470Z 	at org.springframework.beans.factory.support.ConstructorResolver.instantiateUsingFactoryMethod(ConstructorResolver.java:413)
2026-08-16T03:33:32.057894020Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.instantiateUsingFactoryMethod(AbstractAutowireCapableBeanFactory.java:1373)
2026-08-16T03:33:32.057896708Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1203)
2026-08-16T03:33:32.057899194Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.057902128Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.057904640Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.057907224Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.057909639Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.057912065Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:207)
2026-08-16T03:33:32.057914516Z 	at org.springframework.boot.web.servlet.ServletContextInitializerBeans.getOrderedBeansOfType(ServletContextInitializerBeans.java:230)
2026-08-16T03:33:32.057916937Z 	at org.springframework.boot.web.servlet.ServletContextInitializerBeans.getOrderedBeansOfType(ServletContextInitializerBeans.java:221)
2026-08-16T03:33:32.057919398Z 	at org.springframework.boot.web.servlet.ServletContextInitializerBeans.addServletContextInitializerBeans(ServletContextInitializerBeans.java:106)
2026-08-16T03:33:32.057921872Z 	at org.springframework.boot.web.servlet.ServletContextInitializerBeans.<init>(ServletContextInitializerBeans.java:95)
2026-08-16T03:33:32.057924533Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.getServletContextInitializerBeans(ServletWebServerApplicationContext.java:271)
2026-08-16T03:33:32.057930101Z 	at org.springframework.boot.web.servlet.context.ServletWebServerApplicationContext.selfInitialize(ServletWebServerApplicationContext.java:245)
2026-08-16T03:33:32.057932911Z 	at org.springframework.boot.web.embedded.tomcat.TomcatStarter.onStartup(TomcatStarter.java:52)
2026-08-16T03:33:32.057935424Z 	at org.apache.catalina.core.StandardContext.startInternal(StandardContext.java:4456)
2026-08-16T03:33:32.057937891Z 	at org.apache.catalina.util.LifecycleBase.start(LifecycleBase.java:164)
2026-08-16T03:33:32.057940222Z 	at org.apache.catalina.core.ContainerBase$StartChild.call(ContainerBase.java:1201)
2026-08-16T03:33:32.057942604Z 	at org.apache.catalina.core.ContainerBase$StartChild.call(ContainerBase.java:1191)
2026-08-16T03:33:32.057944965Z 	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:317)
2026-08-16T03:33:32.057947243Z 	at org.apache.tomcat.util.threads.InlineExecutorService.execute(InlineExecutorService.java:81)
2026-08-16T03:33:32.057950104Z 	at java.base/java.util.concurrent.AbstractExecutorService.submit(AbstractExecutorService.java:145)
2026-08-16T03:33:32.057952580Z 	at org.apache.catalina.core.ContainerBase.startInternal(ContainerBase.java:747)
2026-08-16T03:33:32.057954962Z 	at org.apache.catalina.core.StandardHost.startInternal(StandardHost.java:783)
2026-08-16T03:33:32.057957284Z 	at org.apache.catalina.util.LifecycleBase.start(LifecycleBase.java:164)
2026-08-16T03:33:32.057959602Z 	at org.apache.catalina.core.ContainerBase$StartChild.call(ContainerBase.java:1201)
2026-08-16T03:33:32.057961927Z 	at org.apache.catalina.core.ContainerBase$StartChild.call(ContainerBase.java:1191)
2026-08-16T03:33:32.057964215Z 	at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:317)
2026-08-16T03:33:32.057966481Z 	at org.apache.tomcat.util.threads.InlineExecutorService.execute(InlineExecutorService.java:81)
2026-08-16T03:33:32.057968794Z 	at java.base/java.util.concurrent.AbstractExecutorService.submit(AbstractExecutorService.java:145)
2026-08-16T03:33:32.057971103Z 	at org.apache.catalina.core.ContainerBase.startInternal(ContainerBase.java:747)
2026-08-16T03:33:32.057973388Z 	at org.apache.catalina.core.StandardEngine.startInternal(StandardEngine.java:201)
2026-08-16T03:33:32.057975748Z 	at org.apache.catalina.util.LifecycleBase.start(LifecycleBase.java:164)
2026-08-16T03:33:32.057979346Z 	at org.apache.catalina.core.StandardService.startInternal(StandardService.java:410)
2026-08-16T03:33:32.057981782Z 	at org.apache.catalina.util.LifecycleBase.start(LifecycleBase.java:164)
2026-08-16T03:33:32.057984125Z 	at org.apache.catalina.core.StandardServer.startInternal(StandardServer.java:868)
2026-08-16T03:33:32.057986495Z 	at org.apache.catalina.util.LifecycleBase.start(LifecycleBase.java:164)
2026-08-16T03:33:32.057988838Z 	at org.apache.catalina.startup.Tomcat.start(Tomcat.java:436)
2026-08-16T03:33:32.057991171Z 	at org.springframework.boot.web.embedded.tomcat.TomcatWebServer.initialize(TomcatWebServer.java:128)
2026-08-16T03:33:32.057996516Z 	... 12 common frames omitted
2026-08-16T03:33:32.057999159Z Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jerseyConfig': Invocation of init method failed
2026-08-16T03:33:32.058001743Z 	at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeInitialization(InitDestroyAnnotationBeanPostProcessor.java:222)
2026-08-16T03:33:32.058004330Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.applyBeanPostProcessorsBeforeInitialization(AbstractAutowireCapableBeanFactory.java:429)
2026-08-16T03:33:32.058007233Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.initializeBean(AbstractAutowireCapableBeanFactory.java:1816)
2026-08-16T03:33:32.058009772Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:607)
2026-08-16T03:33:32.058012210Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058014603Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058017006Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058019543Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058021936Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058024356Z 	at org.springframework.beans.factory.config.DependencyDescriptor.resolveCandidate(DependencyDescriptor.java:254)
2026-08-16T03:33:32.058026773Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.doResolveDependency(DefaultListableBeanFactory.java:1777)
2026-08-16T03:33:32.058029217Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.resolveDependency(DefaultListableBeanFactory.java:1660)
2026-08-16T03:33:32.058031800Z 	at org.springframework.beans.factory.support.ConstructorResolver.resolveAutowiredArgument(ConstructorResolver.java:913)
2026-08-16T03:33:32.058034304Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:791)
2026-08-16T03:33:32.058038705Z 	... 61 common frames omitted
2026-08-16T03:33:32.058042606Z Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'journalEntriesApiResource' defined in file [/app/classes/org/apache/fineract/accounting/journalentry/api/JournalEntriesApiResource.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
2026-08-16T03:33:32.058050866Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:804)
2026-08-16T03:33:32.058053690Z 	at org.springframework.beans.factory.support.ConstructorResolver.autowireConstructor(ConstructorResolver.java:240)
2026-08-16T03:33:32.058056260Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.autowireConstructor(AbstractAutowireCapableBeanFactory.java:1393)
2026-08-16T03:33:32.058058824Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1230)
2026-08-16T03:33:32.058061372Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.058063788Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058066215Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058068658Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058071047Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058073388Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058075757Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.getBeansWithAnnotation(DefaultListableBeanFactory.java:796)
2026-08-16T03:33:32.058078184Z 	at org.springframework.context.support.AbstractApplicationContext.getBeansWithAnnotation(AbstractApplicationContext.java:1464)
2026-08-16T03:33:32.058081046Z 	at org.apache.fineract.infrastructure.core.jersey.JerseyConfig.setup(JerseyConfig.java:58)
2026-08-16T03:33:32.058083509Z 	at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
2026-08-16T03:33:32.058085905Z 	at java.base/java.lang.reflect.Method.invoke(Method.java:580)
2026-08-16T03:33:32.058088321Z 	at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMethod.invoke(InitDestroyAnnotationBeanPostProcessor.java:457)
2026-08-16T03:33:32.058090867Z 	at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor$LifecycleMetadata.invokeInitMethods(InitDestroyAnnotationBeanPostProcessor.java:401)
2026-08-16T03:33:32.058093332Z 	at org.springframework.beans.factory.annotation.InitDestroyAnnotationBeanPostProcessor.postProcessBeforeInitialization(InitDestroyAnnotationBeanPostProcessor.java:219)
2026-08-16T03:33:32.058098756Z 	... 74 common frames omitted
2026-08-16T03:33:32.058101489Z Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
2026-08-16T03:33:32.058105346Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:804)
2026-08-16T03:33:32.058107828Z 	at org.springframework.beans.factory.support.ConstructorResolver.autowireConstructor(ConstructorResolver.java:240)
2026-08-16T03:33:32.058110837Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.autowireConstructor(AbstractAutowireCapableBeanFactory.java:1393)
2026-08-16T03:33:32.058113447Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1230)
2026-08-16T03:33:32.058115986Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.058118491Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058120942Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058123380Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058125796Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058128171Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058130507Z 	at org.springframework.beans.factory.config.DependencyDescriptor.resolveCandidate(DependencyDescriptor.java:254)
2026-08-16T03:33:32.058132994Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.doResolveDependency(DefaultListableBeanFactory.java:1777)
2026-08-16T03:33:32.058135476Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.resolveDependency(DefaultListableBeanFactory.java:1660)
2026-08-16T03:33:32.058137874Z 	at org.springframework.beans.factory.support.ConstructorResolver.resolveAutowiredArgument(ConstructorResolver.java:913)
2026-08-16T03:33:32.058140528Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:791)
2026-08-16T03:33:32.058145897Z 	... 91 common frames omitted
2026-08-16T03:33:32.058149014Z Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
2026-08-16T03:33:32.058152369Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:804)
2026-08-16T03:33:32.058154787Z 	at org.springframework.beans.factory.support.ConstructorResolver.autowireConstructor(ConstructorResolver.java:240)
2026-08-16T03:33:32.058157233Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.autowireConstructor(AbstractAutowireCapableBeanFactory.java:1393)
2026-08-16T03:33:32.058159673Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1230)
2026-08-16T03:33:32.058162102Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.058164585Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058167011Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058169375Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058171807Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058174534Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058177056Z 	at org.springframework.beans.factory.config.DependencyDescriptor.resolveCandidate(DependencyDescriptor.java:254)
2026-08-16T03:33:32.058179477Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.doResolveDependency(DefaultListableBeanFactory.java:1777)
2026-08-16T03:33:32.058181887Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.resolveDependency(DefaultListableBeanFactory.java:1660)
2026-08-16T03:33:32.058184318Z 	at org.springframework.beans.factory.support.ConstructorResolver.resolveAutowiredArgument(ConstructorResolver.java:913)
2026-08-16T03:33:32.058186709Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:791)
2026-08-16T03:33:32.058189450Z 	... 105 common frames omitted
2026-08-16T03:33:32.058191882Z Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
2026-08-16T03:33:32.058197716Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveReference(BeanDefinitionValueResolver.java:377)
2026-08-16T03:33:32.058200447Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveValueIfNecessary(BeanDefinitionValueResolver.java:135)
2026-08-16T03:33:32.058203068Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.applyPropertyValues(AbstractAutowireCapableBeanFactory.java:1723)
2026-08-16T03:33:32.058205627Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.populateBean(AbstractAutowireCapableBeanFactory.java:1472)
2026-08-16T03:33:32.058208166Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:606)
2026-08-16T03:33:32.058210630Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058213075Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058215533Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058217955Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058220425Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058222832Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.doResolveDependency(DefaultListableBeanFactory.java:1715)
2026-08-16T03:33:32.058225284Z 	at org.springframework.beans.factory.support.DefaultListableBeanFactory.resolveDependency(DefaultListableBeanFactory.java:1660)
2026-08-16T03:33:32.058227757Z 	at org.springframework.beans.factory.support.ConstructorResolver.resolveAutowiredArgument(ConstructorResolver.java:913)
2026-08-16T03:33:32.058230485Z 	at org.springframework.beans.factory.support.ConstructorResolver.createArgumentArray(ConstructorResolver.java:791)
2026-08-16T03:33:32.058232924Z 	... 119 common frames omitted
2026-08-16T03:33:32.058235263Z Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jpaSharedEM_entityManagerFactory': Cannot resolve reference to bean 'entityManagerFactory' while setting constructor argument
2026-08-16T03:33:32.058237894Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveReference(BeanDefinitionValueResolver.java:377)
2026-08-16T03:33:32.058240334Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveValueIfNecessary(BeanDefinitionValueResolver.java:135)
2026-08-16T03:33:32.058242804Z 	at org.springframework.beans.factory.support.ConstructorResolver.resolveConstructorArguments(ConstructorResolver.java:691)
2026-08-16T03:33:32.058248087Z 	at org.springframework.beans.factory.support.ConstructorResolver.instantiateUsingFactoryMethod(ConstructorResolver.java:513)
2026-08-16T03:33:32.058250767Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.instantiateUsingFactoryMethod(AbstractAutowireCapableBeanFactory.java:1373)
2026-08-16T03:33:32.058253344Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBeanInstance(AbstractAutowireCapableBeanFactory.java:1203)
2026-08-16T03:33:32.058255856Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:569)
2026-08-16T03:33:32.058258358Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058261085Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058263581Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058266945Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058269356Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058271829Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveReference(BeanDefinitionValueResolver.java:365)
2026-08-16T03:33:32.058274576Z 	... 132 common frames omitted
2026-08-16T03:33:32.058276974Z Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'tenantDatabaseUpgradeService' defined in file [/app/classes/org/apache/fineract/infrastructure/core/service/migration/TenantDatabaseUpgradeService.class]: Failed to obtain JDBC Connection
2026-08-16T03:33:32.058279693Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.initializeBean(AbstractAutowireCapableBeanFactory.java:1824)
2026-08-16T03:33:32.058282174Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:607)
2026-08-16T03:33:32.058284593Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.createBean(AbstractAutowireCapableBeanFactory.java:529)
2026-08-16T03:33:32.058287000Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.lambda$doGetBean$0(AbstractBeanFactory.java:339)
2026-08-16T03:33:32.058289535Z 	at org.springframework.beans.factory.support.DefaultSingletonBeanRegistry.getSingleton(DefaultSingletonBeanRegistry.java:373)
2026-08-16T03:33:32.058291920Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:337)
2026-08-16T03:33:32.058294304Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058296788Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.doGetBean(AbstractBeanFactory.java:315)
2026-08-16T03:33:32.058301826Z 	at org.springframework.beans.factory.support.AbstractBeanFactory.getBean(AbstractBeanFactory.java:202)
2026-08-16T03:33:32.058304720Z 	at org.springframework.beans.factory.support.BeanDefinitionValueResolver.resolveReference(BeanDefinitionValueResolver.java:365)
2026-08-16T03:33:32.058307326Z 	... 144 common frames omitted
2026-08-16T03:33:32.058309732Z Caused by: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection
2026-08-16T03:33:32.058312223Z 	at org.springframework.jdbc.datasource.DataSourceUtils.getConnection(DataSourceUtils.java:84)
2026-08-16T03:33:32.058314699Z 	at org.springframework.jdbc.core.JdbcTemplate.execute(JdbcTemplate.java:653)
2026-08-16T03:33:32.058317055Z 	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:723)
2026-08-16T03:33:32.058319398Z 	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:754)
2026-08-16T03:33:32.058321732Z 	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:767)
2026-08-16T03:33:32.058324392Z 	at org.springframework.jdbc.core.JdbcTemplate.queryForObject(JdbcTemplate.java:889)
2026-08-16T03:33:32.058326969Z 	at org.springframework.jdbc.core.JdbcTemplate.queryForObject(JdbcTemplate.java:918)
2026-08-16T03:33:32.058329410Z 	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
2026-08-16T03:33:32.058331823Z 	at org.apache.fineract.infrastructure.core.service.database.DatabaseIndependentQueryService.isTablePresent(DatabaseIndependentQueryService.java:63)
2026-08-16T03:33:32.058334260Z 	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseStateVerifier.isFirstLiquibaseMigration(TenantDatabaseStateVerifier.java:48)
2026-08-16T03:33:32.058336717Z 	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseUpgradeService.upgradeTenantStore(TenantDatabaseUpgradeService.java:107)
2026-08-16T03:33:32.058339105Z 	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseUpgradeService.afterPropertiesSet(TenantDatabaseUpgradeService.java:92)
2026-08-16T03:33:32.058341512Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.invokeInitMethods(AbstractAutowireCapableBeanFactory.java:1871)
2026-08-16T03:33:32.058343934Z 	at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.initializeBean(AbstractAutowireCapableBeanFactory.java:1820)
2026-08-16T03:33:32.058346417Z 	... 153 common frames omitted
2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
2026-08-16T03:33:32.058371204Z 	at com.zaxxer.hikari.util.DriverDataSource.getConnection(DriverDataSource.java:144)
2026-08-16T03:33:32.058373519Z 	at com.zaxxer.hikari.pool.PoolBase.newConnection(PoolBase.java:370)
2026-08-16T03:33:32.058376113Z 	at com.zaxxer.hikari.pool.PoolBase.newPoolEntry(PoolBase.java:207)
2026-08-16T03:33:32.058378461Z 	at com.zaxxer.hikari.pool.HikariPool.createPoolEntry(HikariPool.java:488)
2026-08-16T03:33:32.058380833Z 	at com.zaxxer.hikari.pool.HikariPool.checkFailFast(HikariPool.java:576)
2026-08-16T03:33:32.058383259Z 	at com.zaxxer.hikari.pool.HikariPool.<init>(HikariPool.java:97)
2026-08-16T03:33:32.058385765Z 	at com.zaxxer.hikari.HikariDataSource.getConnection(HikariDataSource.java:111)
2026-08-16T03:33:32.058388292Z 	at org.springframework.jdbc.datasource.DataSourceUtils.fetchConnection(DataSourceUtils.java:160)
2026-08-16T03:33:32.058390730Z 	at org.springframework.jdbc.datasource.DataSourceUtils.doGetConnection(DataSourceUtils.java:118)
2026-08-16T03:33:32.058393054Z 	at org.springframework.jdbc.datasource.DataSourceUtils.getConnection(DataSourceUtils.java:81)
2026-08-16T03:33:32.058395438Z 	... 166 common frames omitted
2026-08-16T03:33:32.058397803Z 

================================================================
## FINERACT DATABASE / JDBC ERRORS
================================================================
2026-08-16 03:33:20.832 - INFO 1  [      no-tenant] --- [           main] org.apache.fineract.ServerApplication    : Starting ServerApplication using Java 21.0.11 with PID 1 (/app/classes started by nobody in /)
2026-08-16 03:33:20.833 - INFO 1  [      no-tenant] --- [           main] org.apache.fineract.ServerApplication    : No active profile set, falling back to 1 default profile: "default"
2026-08-16 03:33:24.309 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Multiple Spring Data modules found, entering strict repository configuration mode
2026-08-16 03:33:24.310 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JDBC repositories in DEFAULT mode.
2026-08-16 03:33:24.426 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 109 ms. Found 3 JDBC repository interfaces.
2026-08-16 03:33:24.502 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Multiple Spring Data modules found, entering strict repository configuration mode
2026-08-16 03:33:24.502 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Bootstrapping Spring Data JPA repositories in DEFAULT mode.
2026-08-16 03:33:25.242 - INFO 1  [      no-tenant] --- [           main] .s.d.r.c.RepositoryConfigurationDelegate : Finished Spring Data repository scanning in 737 ms. Found 196 JPA repository interfaces.
2026-08-16 03:33:25.247 - INFO 1  [      no-tenant] --- [           main] o.s.b.f.s.DefaultListableBeanFactory     : Overriding bean definition for bean 'jpaAuditingHandler' with a different definition: replacing [Root bean: class=org.springframework.data.auditing.AuditingHandler; scope=; abstract=false; lazyInit=null; autowireMode=2; dependencyCheck=0; autowireCandidate=true; primary=false; fallback=false; factoryBeanName=null; factoryMethodName=from; initMethodNames=null; destroyMethodNames=null] with [Root bean: class=org.apache.fineract.infrastructure.core.auditing.CustomAuditingHandler; scope=prototype; abstract=false; lazyInit=null; autowireMode=0; dependencyCheck=0; autowireCandidate=true; primary=false; fallback=false; factoryBeanName=null; factoryMethodName=null; initMethodNames=null; destroyMethodNames=null]
2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobRepository already defined in the application context, skipping the registration of a jobRepository
2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobExplorer already defined in the application context, skipping the registration of a jobExplorer
2026-08-16 03:33:25.283 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Bean jobLauncher already defined in the application context, skipping the registration of a jobLauncher
2026-08-16 03:33:25.286 - INFO 1  [      no-tenant] --- [           main] o.s.b.c.c.annotation.BatchRegistrar      : Finished Spring Batch infrastructure beans configuration in 4 ms.
2026-08-16 03:33:27.008 - INFO 1  [      no-tenant] --- [           main] faultConfiguringBeanFactoryPostProcessor : No bean named 'errorChannel' has been explicitly defined. Therefore, a default PublishSubscribeChannel will be created.
2026-08-16 03:33:27.014 - INFO 1  [      no-tenant] --- [           main] faultConfiguringBeanFactoryPostProcessor : No bean named 'integrationHeaderChannelRegistry' has been explicitly defined. Therefore, a default DefaultHeaderChannelRegistry will be created.
2026-08-16 03:33:27.957 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'fineract-org.apache.fineract.infrastructure.core.config.FineractProperties' of type [org.apache.fineract.infrastructure.core.config.FineractProperties] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:27.967 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'cacheConfig' of type [org.apache.fineract.infrastructure.core.config.cache.CacheConfig$$SpringCGLIB$$0] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.467 - WARN 1  [      no-tenant] --- [nPool-worker-19] org.reflections.Reflections              : could not create Vfs.Dir from url. ignoring the exception and continuing
org.reflections.ReflectionsException: could not create Vfs.Dir from url, no matching UrlType was found [file:/app/plugins/*]
2026-08-16 03:33:29.647 - INFO 1  [      no-tenant] --- [           main] org.reflections.Reflections              : Reflections took 1495 ms to scan 369 urls, producing 728 keys and 92133 values
2026-08-16 03:33:29.728 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=codes
2026-08-16 03:33:29.731 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'codes' created in EhcacheManager.
2026-08-16 03:33:29.733 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=calendarInstances
2026-08-16 03:33:29.734 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'calendarInstances' created in EhcacheManager.
2026-08-16 03:33:29.736 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=code_values
2026-08-16 03:33:29.736 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'code_values' created in EhcacheManager.
2026-08-16 03:33:29.737 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tellers
2026-08-16 03:33:29.738 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tellers' created in EhcacheManager.
2026-08-16 03:33:29.739 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=officesForDropdown
2026-08-16 03:33:29.739 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'officesForDropdown' created in EhcacheManager.
2026-08-16 03:33:29.741 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=offices
2026-08-16 03:33:29.741 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'offices' created in EhcacheManager.
2026-08-16 03:33:29.742 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=userTFAccessToken
2026-08-16 03:33:29.743 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'userTFAccessToken' created in EhcacheManager.
2026-08-16 03:33:29.744 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=officesById
2026-08-16 03:33:29.744 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'officesById' created in EhcacheManager.
2026-08-16 03:33:29.746 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=payment_types
2026-08-16 03:33:29.746 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'payment_types' created in EhcacheManager.
2026-08-16 03:33:29.747 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=usersByUsername
2026-08-16 03:33:29.748 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'usersByUsername' created in EhcacheManager.
2026-08-16 03:33:29.749 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=externalEventConfigurationByType
2026-08-16 03:33:29.750 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'externalEventConfigurationByType' created in EhcacheManager.
2026-08-16 03:33:29.751 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=externalAssetOwnerLoanProductAttributes
2026-08-16 03:33:29.751 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'externalAssetOwnerLoanProductAttributes' created in EhcacheManager.
2026-08-16 03:33:29.752 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=users
2026-08-16 03:33:29.752 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'users' created in EhcacheManager.
2026-08-16 03:33:29.753 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=charges
2026-08-16 03:33:29.753 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'charges' created in EhcacheManager.
2026-08-16 03:33:29.755 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tenantsById
2026-08-16 03:33:29.755 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tenantsById' created in EhcacheManager.
2026-08-16 03:33:29.756 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=paymentTypesWithCode
2026-08-16 03:33:29.756 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'paymentTypesWithCode' created in EhcacheManager.
2026-08-16 03:33:29.757 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=funds
2026-08-16 03:33:29.757 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'funds' created in EhcacheManager.
2026-08-16 03:33:29.758 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=tfConfig
2026-08-16 03:33:29.759 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'tfConfig' created in EhcacheManager.
2026-08-16 03:33:29.760 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=hooks
2026-08-16 03:33:29.760 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'hooks' created in EhcacheManager.
2026-08-16 03:33:29.761 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=configByName
2026-08-16 03:33:29.761 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'configByName' created in EhcacheManager.
2026-08-16 03:33:29.762 - INFO 1  [      no-tenant] --- [           main] org.ehcache.jsr107.Eh107CacheManager     : Registering Ehcache MBean javax.cache:type=CacheStatistics,CacheManager=urn.X-ehcache.jsr107-default-config,Cache=currencies
2026-08-16 03:33:29.762 - INFO 1  [      no-tenant] --- [           main] org.ehcache.core.EhcacheManager          : Cache 'currencies' created in EhcacheManager.
2026-08-16 03:33:29.764 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'ehCacheManager' of type [org.springframework.cache.jcache.JCacheCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.774 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'defaultCacheManager' of type [org.apache.fineract.infrastructure.core.config.cache.TransactionBoundCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.777 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'runtimeDelegatingCacheManager' of type [org.apache.fineract.infrastructure.cache.service.RuntimeDelegatingCacheManager] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.780 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'platformCacheConfiguration' of type [org.apache.fineract.infrastructure.cache.PlatformCacheConfiguration$$SpringCGLIB$$0] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.808 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'samplingConfiguration' of type [org.apache.fineract.infrastructure.core.diagnostics.performance.sampling.core.SamplingConfiguration] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:29.812 - WARN 1  [      no-tenant] --- [           main] trationDelegate$BeanPostProcessorChecker : Bean 'samplingServiceFactory' of type [org.apache.fineract.infrastructure.core.diagnostics.performance.sampling.core.SamplingServiceFactory] is not eligible for getting processed by all BeanPostProcessors (for example: not eligible for auto-proxying). Is this bean getting eagerly injected/applied to a currently created BeanPostProcessor [samplingBeanPostProcessor]? Check the corresponding BeanPostProcessor declaration and its dependencies/advisors. If this bean does not have to be post-processed, declare it with ROLE_INFRASTRUCTURE.
2026-08-16 03:33:30.348 - INFO 1  [      no-tenant] --- [           main] o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat initialized with port 8443 (https)
2026-08-16 03:33:30.362 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardService   : Starting service [Tomcat]
2026-08-16 03:33:30.363 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardEngine    : Starting Servlet engine: [Apache Tomcat/10.1.55]
2026-08-16 03:33:30.469 - INFO 1  [      no-tenant] --- [           main] o.a.c.c.C.[.[.[/fineract-provider]       : Initializing Spring embedded WebApplicationContext
2026-08-16 03:33:30.470 - INFO 1  [      no-tenant] --- [           main] w.s.c.ServletWebServerApplicationContext : Root WebApplicationContext: initialization completed in 9622 ms
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : Upgrading tenant store DB at fineract-db:5432
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.password: ****
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.parameters: 
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.timezone: UTC
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.description: Default Demo Tenant
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.identifier: default
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.name: fineract_default
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - liquibase.analytics.enabled: false
2026-08-16 03:33:30.838 - INFO 1  [      no-tenant] --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Starting...
2026-08-16 03:33:31.985 -ERROR 1  [      no-tenant] --- [           main] o.s.b.web.embedded.tomcat.TomcatStarter  : Error starting Tomcat context. Exception: org.springframework.beans.factory.UnsatisfiedDependencyException. Message: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
2026-08-16 03:33:32.011 - INFO 1  [      no-tenant] --- [           main] o.apache.catalina.core.StandardService   : Stopping service [Tomcat]
2026-08-16 03:33:32.018 - WARN 1  [      no-tenant] --- [           main] ConfigServletWebServerApplicationContext : Exception encountered during context initialization - cancelling refresh attempt: org.springframework.context.ApplicationContextException: Unable to start web server
2026-08-16 03:33:32.041 - INFO 1  [      no-tenant] --- [           main] .s.b.a.l.ConditionEvaluationReportLogger : 
Error starting ApplicationContext. To display the condition evaluation report re-run your application with 'debug' enabled.
2026-08-16 03:33:32.055 -ERROR 1  [      no-tenant] --- [           main] o.s.boot.SpringApplication               : Application run failed
org.springframework.context.ApplicationContextException: Unable to start web server
Caused by: org.springframework.boot.web.server.WebServerException: Unable to start embedded Tomcat
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jerseyConfig': Invocation of init method failed
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'journalEntriesApiResource' defined in file [/app/classes/org/apache/fineract/accounting/journalentry/api/JournalEntriesApiResource.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jpaSharedEM_entityManagerFactory': Cannot resolve reference to bean 'entityManagerFactory' while setting constructor argument
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'tenantDatabaseUpgradeService' defined in file [/app/classes/org/apache/fineract/infrastructure/core/service/migration/TenantDatabaseUpgradeService.class]: Failed to obtain JDBC Connection
Caused by: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection
	at org.springframework.jdbc.datasource.DataSourceUtils.getConnection(DataSourceUtils.java:84)
	at org.springframework.jdbc.core.JdbcTemplate.execute(JdbcTemplate.java:653)
	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:723)
	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:754)
	at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:767)
	at org.springframework.jdbc.core.JdbcTemplate.queryForObject(JdbcTemplate.java:889)
	at org.springframework.jdbc.core.JdbcTemplate.queryForObject(JdbcTemplate.java:918)
	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
	at org.apache.fineract.infrastructure.core.service.database.DatabaseIndependentQueryService.isTablePresent(DatabaseIndependentQueryService.java:63)
	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseStateVerifier.isFirstLiquibaseMigration(TenantDatabaseStateVerifier.java:48)
	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseUpgradeService.upgradeTenantStore(TenantDatabaseUpgradeService.java:107)
	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseUpgradeService.afterPropertiesSet(TenantDatabaseUpgradeService.java:92)
Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
	at org.postgresql.Driver.makeConnection(Driver.java:448)
	at org.postgresql.Driver.connect(Driver.java:298)
	at com.zaxxer.hikari.util.DriverDataSource.getConnection(DriverDataSource.java:144)
	at com.zaxxer.hikari.pool.PoolBase.newConnection(PoolBase.java:370)
	at com.zaxxer.hikari.pool.PoolBase.newPoolEntry(PoolBase.java:207)
	at com.zaxxer.hikari.pool.HikariPool.createPoolEntry(HikariPool.java:488)
	at com.zaxxer.hikari.pool.HikariPool.checkFailFast(HikariPool.java:576)
	at com.zaxxer.hikari.pool.HikariPool.<init>(HikariPool.java:97)
	at com.zaxxer.hikari.HikariDataSource.getConnection(HikariDataSource.java:111)
	at org.springframework.jdbc.datasource.DataSourceUtils.fetchConnection(DataSourceUtils.java:160)
	at org.springframework.jdbc.datasource.DataSourceUtils.doGetConnection(DataSourceUtils.java:118)
	at org.springframework.jdbc.datasource.DataSourceUtils.getConnection(DataSourceUtils.java:81)

================================================================
## POSTGRES LOGS - LAST 500 LINES
================================================================

$ docker logs --timestamps --tail 500 fineract-db
2026-08-16T03:28:11.369628526Z The files belonging to this database system will be owned by user "postgres".
2026-08-16T03:28:11.369675619Z This user must also own the server process.
2026-08-16T03:28:11.369686480Z 
2026-08-16T03:28:11.370790647Z The database cluster will be initialized with locale "en_US.utf8".
2026-08-16T03:28:11.370807804Z The default database encoding has accordingly been set to "UTF8".
2026-08-16T03:28:11.370811979Z The default text search configuration will be set to "english".
2026-08-16T03:28:11.370815029Z 
2026-08-16T03:28:11.370817337Z Data page checksums are disabled.
2026-08-16T03:28:11.370819385Z 
2026-08-16T03:28:11.370821705Z fixing permissions on existing directory /var/lib/postgresql/data ... ok
2026-08-16T03:28:11.370823886Z creating subdirectories ... ok
2026-08-16T03:28:11.370825837Z selecting dynamic shared memory implementation ... posix
2026-08-16T03:28:11.387571231Z selecting default "max_connections" ... 100
2026-08-16T03:28:11.401952200Z selecting default "shared_buffers" ... 128MB
2026-08-16T03:28:11.416125584Z selecting default time zone ... Etc/UTC
2026-08-16T03:28:11.416517143Z creating configuration files ... ok
2026-08-16T03:28:11.496947181Z running bootstrap script ... ok
2026-08-16T03:28:11.720818134Z performing post-bootstrap initialization ... ok
2026-08-16T03:28:12.604480721Z syncing data to disk ... ok
2026-08-16T03:28:12.604498327Z initdb: warning: enabling "trust" authentication for local connections
2026-08-16T03:28:12.604534282Z initdb: hint: You can change this by editing pg_hba.conf or using the option -A, or --auth-local and --auth-host, the next time you run initdb.
2026-08-16T03:28:12.604519512Z 
2026-08-16T03:28:12.604547340Z 
2026-08-16T03:28:12.604551692Z Success. You can now start the database server using:
2026-08-16T03:28:12.604555414Z 
2026-08-16T03:28:12.604558830Z     pg_ctl -D /var/lib/postgresql/data -l logfile start
2026-08-16T03:28:12.604562657Z 
2026-08-16T03:28:12.642438921Z waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
2026-08-16T03:28:12.643969559Z 2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
2026-08-16T03:28:12.648506716Z 2026-08-16 03:28:12.648 UTC [51] LOG:  database system was shut down at 2026-08-16 03:28:11 UTC
2026-08-16T03:28:12.652077543Z 2026-08-16 03:28:12.652 UTC [48] LOG:  database system is ready to accept connections
2026-08-16T03:28:12.725715911Z  done
2026-08-16T03:28:12.725749684Z server started
2026-08-16T03:28:12.831176356Z CREATE DATABASE
2026-08-16T03:28:12.831469384Z 
2026-08-16T03:28:12.831489092Z 
2026-08-16T03:28:12.831501349Z /usr/local/bin/docker-entrypoint.sh: ignoring /docker-entrypoint-initdb.d/*
2026-08-16T03:28:12.831513617Z 
2026-08-16T03:28:12.832161674Z waiting for server to shut down....2026-08-16 03:28:12.832 UTC [48] LOG:  received fast shutdown request
2026-08-16T03:28:12.833065903Z 2026-08-16 03:28:12.833 UTC [48] LOG:  aborting any active transactions
2026-08-16T03:28:12.834516140Z 2026-08-16 03:28:12.834 UTC [48] LOG:  background worker "logical replication launcher" (PID 54) exited with exit code 1
2026-08-16T03:28:12.834627324Z 2026-08-16 03:28:12.834 UTC [49] LOG:  shutting down
2026-08-16T03:28:12.835844534Z 2026-08-16 03:28:12.835 UTC [49] LOG:  checkpoint starting: shutdown immediate
2026-08-16T03:28:13.159901005Z 2026-08-16 03:28:13.159 UTC [49] LOG:  checkpoint complete: wrote 925 buffers (5.6%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.018 s, sync=0.301 s, total=0.326 s; sync files=301, longest=0.004 s, average=0.001 s; distance=4256 kB, estimate=4256 kB; lsn=0/19179B8, redo lsn=0/19179B8
2026-08-16T03:28:13.166020340Z 2026-08-16 03:28:13.165 UTC [48] LOG:  database system is shut down
2026-08-16T03:28:13.232941952Z  done
2026-08-16T03:28:13.232970346Z server stopped
2026-08-16T03:28:13.236181999Z 
2026-08-16T03:28:13.236202940Z PostgreSQL init process complete; ready for start up.
2026-08-16T03:28:13.236207732Z 
2026-08-16T03:28:13.255104630Z 2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
2026-08-16T03:28:13.255410219Z 2026-08-16 03:28:13.255 UTC [1] LOG:  listening on IPv4 address "0.0.0.0", port 5432
2026-08-16T03:28:13.255449343Z 2026-08-16 03:28:13.255 UTC [1] LOG:  listening on IPv6 address "::", port 5432
2026-08-16T03:28:13.258679671Z 2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
2026-08-16T03:28:13.261567424Z 2026-08-16 03:28:13.261 UTC [64] LOG:  database system was shut down at 2026-08-16 03:28:13 UTC
2026-08-16T03:28:13.267441387Z 2026-08-16 03:28:13.266 UTC [1] LOG:  database system is ready to accept connections
2026-08-16T03:33:13.361792892Z 2026-08-16 03:33:13.361 UTC [62] LOG:  checkpoint starting: time
2026-08-16T03:33:17.795177422Z 2026-08-16 03:33:17.793 UTC [62] LOG:  checkpoint complete: wrote 47 buffers (0.3%); 0 WAL file(s) added, 0 removed, 0 recycled; write=4.417 s, sync=0.011 s, total=4.433 s; sync files=12, longest=0.002 s, average=0.001 s; distance=278 kB, estimate=278 kB; lsn=0/195D350, redo lsn=0/195D2F8
2026-08-16T03:33:30.979907974Z 2026-08-16 03:33:30.979 UTC [594] FATAL:  password authentication failed for user "root"
2026-08-16T03:33:30.979946319Z 2026-08-16 03:33:30.979 UTC [594] DETAIL:  Role "root" does not exist.
2026-08-16T03:33:30.979951447Z 	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"

================================================================
## POSTGRES AUTHENTICATION ERRORS
================================================================
The files belonging to this database system will be owned by user "postgres".
fixing permissions on existing directory /var/lib/postgresql/data ... ok
selecting default "max_connections" ... 100
initdb: warning: enabling "trust" authentication for local connections
    pg_ctl -D /var/lib/postgresql/data -l logfile start
waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
2026-08-16 03:28:12.652 UTC [48] LOG:  database system is ready to accept connections
PostgreSQL init process complete; ready for start up.
2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
2026-08-16 03:28:13.266 UTC [1] LOG:  database system is ready to accept connections
2026-08-16 03:33:30.979 UTC [594] FATAL:  password authentication failed for user "root"
2026-08-16 03:33:30.979 UTC [594] DETAIL:  Role "root" does not exist.
	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"

================================================================
## STACK TRACE ANALYSIS
================================================================
2026-08-16 03:33:29.467 - WARN 1  [      no-tenant] --- [nPool-worker-19] org.reflections.Reflections              : could not create Vfs.Dir from url. ignoring the exception and continuing
org.reflections.ReflectionsException: could not create Vfs.Dir from url, no matching UrlType was found [file:/app/plugins/*]
2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - liquibase.analytics.enabled: false
2026-08-16 03:33:30.838 - INFO 1  [      no-tenant] --- [           main] com.zaxxer.hikari.HikariDataSource       : HikariPool-1 - Starting...
2026-08-16 03:33:31.985 -ERROR 1  [      no-tenant] --- [           main] o.s.b.web.embedded.tomcat.TomcatStarter  : Error starting Tomcat context. Exception: org.springframework.beans.factory.UnsatisfiedDependencyException. Message: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
2026-08-16 03:33:32.018 - WARN 1  [      no-tenant] --- [           main] ConfigServletWebServerApplicationContext : Exception encountered during context initialization - cancelling refresh attempt: org.springframework.context.ApplicationContextException: Unable to start web server
org.springframework.context.ApplicationContextException: Unable to start web server
Caused by: org.springframework.boot.web.server.WebServerException: Unable to start embedded Tomcat
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'org.springframework.boot.autoconfigure.jersey.JerseyAutoConfiguration': Unsatisfied dependency expressed through constructor parameter 1: Error creating bean with name 'jerseyConfig': Invocation of init method failed
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jerseyConfig': Invocation of init method failed
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'journalEntriesApiResource' defined in file [/app/classes/org/apache/fineract/accounting/journalentry/api/JournalEntriesApiResource.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'springSecurityPlatformSecurityContext' defined in URL [jar:file:/app/libs/fineract-security-1.16.0-SNAPSHOT.jar!/org/apache/fineract/infrastructure/security/service/SpringSecurityPlatformSecurityContext.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.UnsatisfiedDependencyException: Error creating bean with name 'configurationDomainServiceJpa' defined in file [/app/classes/org/apache/fineract/infrastructure/configuration/domain/ConfigurationDomainServiceJpa.class]: Unsatisfied dependency expressed through constructor parameter 0: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'permissionRepository' defined in org.apache.fineract.useradministration.domain.PermissionRepository defined in @EnableJpaRepositories declared on JPAConfig: Cannot resolve reference to bean 'jpaSharedEM_entityManagerFactory' while setting bean property 'entityManager'
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'jpaSharedEM_entityManagerFactory': Cannot resolve reference to bean 'entityManagerFactory' while setting constructor argument
Caused by: org.springframework.beans.factory.BeanCreationException: Error creating bean with name 'tenantDatabaseUpgradeService' defined in file [/app/classes/org/apache/fineract/infrastructure/core/service/migration/TenantDatabaseUpgradeService.class]: Failed to obtain JDBC Connection
Caused by: org.springframework.jdbc.CannotGetJdbcConnectionException: Failed to obtain JDBC Connection
	at org.apache.fineract.infrastructure.core.service.migration.TenantDatabaseStateVerifier.isFirstLiquibaseMigration(TenantDatabaseStateVerifier.java:48)
Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
	at com.zaxxer.hikari.pool.HikariPool.createPoolEntry(HikariPool.java:488)
	at com.zaxxer.hikari.pool.HikariPool.checkFailFast(HikariPool.java:576)
	at com.zaxxer.hikari.pool.HikariPool.<init>(HikariPool.java:97)

================================================================
## SEMANTIC DATABASE CONFIGURATION SEARCH
================================================================
Searching repository for database technologies and identities.
./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./.github/workflows/build-docker.yml:21:          - db_type: mariadb
./.github/workflows/build-mariadb.yml:1:name: Fineract Docker & Unit- & Integration tests - MariaDB
./.github/workflows/build-mariadb.yml:14:    name: MariaDB Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-mariadb.yml:29:      COMPOSE_FILE: docker-compose-mariadb-test.yml
./.github/workflows/build-mariadb.yml:30:      DOCKER_LOG_DIR: ci-logs/mariadb-shard-${{ matrix.shard_index }}
./.github/workflows/build-mariadb.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-mariadb.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-mariadb.yml:209:          name: test-results-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mariadb.yml:235:          name: server-logs-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mysql.yml:1:name: Fineract Docker & Unit- & Integration tests - MySQL
./.github/workflows/build-mysql.yml:14:    name: MySQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-mysql.yml:29:      COMPOSE_FILE: docker-compose-mysql-test.yml
./.github/workflows/build-mysql.yml:30:      DOCKER_LOG_DIR: ci-logs/mysql-shard-${{ matrix.shard_index }}
./.github/workflows/build-mysql.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-mysql.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-mysql.yml:209:          name: test-results-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mysql.yml:235:          name: server-logs-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/full-build-ci.yml:88:  run-integrations-tests-on-mysql:
./.github/workflows/full-build-ci.yml:90:    uses: ./.github/workflows/build-mysql.yml
./.github/workflows/full-build-ci.yml:94:  run-integrations-tests-on-mariadb:
./.github/workflows/full-build-ci.yml:96:    uses: ./.github/workflows/build-mariadb.yml
./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./README.md:130:MariaDB example:
./README.md:133:# Assumes mariadb-java-client.jar exists in current dir.
./README.md:134:# For MariaDB or MySQL, override default settings such as these:
./README.md:135:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./README.md:136:export FINERACT_DEFAULT_TENANTDB_PORT=3306
./README.md:137:export FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://localhost:3306/fineract_tenants
./README.md:144:> Versions of mariadb driver and Fineract JARs are omitted from filenames above for brevity.
./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./README.md:198:**not** included due to license incompatibility (see LICENSE section below). To use Fineract with MySQL or MariaDB,
./README.md:350:# start mariadb in background
./README.md:351:docker run --name mariadb-12.2 -p 3306:3306 -e MARIADB_ROOT_PASSWORD=mysql -d mariadb:12.2.2 --innodb-snapshot-isolation=OFF
./README.md:353:docker rm -f mariadb-12.2
./README.md:356:Beware that this container database keeps its state inside the container and not on the host filesystem.  It is lost when you destroy (rm) this container.  This is typically fine for development.  See [Caveats: Where to Store Data on the database container documentation](https://hub.docker.com/_/mariadb) regarding how to make it persistent instead of ephemeral.
./README.md:359:MySQL/MariaDB and UTC timezone
./README.md:361:With release `1.8.0` we introduced improved date time handling in Fineract. Date time is stored in UTC, and UTC timezone enforced even on the JDBC driver, e. g. for MySQL:
./README.md:367:If you use MySQL as Fineract database, the following configuration is highly recommended:
./README.md:370:* Run the MySQL database server in UTC (if you use managed services like AWS RDS, then this should be the default anyway, but it would be good to double-check)
./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./README.md:376:* ... and MySQL saves the LocalDateTime in UTC: 2022-08-11 15:15
./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./README.md:379:If a previously used Fineract instance didn't run in UTC (backward compatibility), all prior dates will be read wrongly by MySQL. This can cause issues, when you run the database migration scripts.
./README.md:387:Please check `application.properties` to see which connection pool settings can be tweaked. The associated environment variables are prefixed with `FINERACT_HIKARI_*`. You can find more information about specific connection pool settings at the [HikariCP Github repository](https://github.com/brettwooldridge/HikariCP?tab=readme-ov-file#gear-configuration-knobs-baby).
./README.md:389:NOTE: We keep backwards compatibility until one of the next releases to ensure that things are working as expected. Environment variables prefixed `fineract_tenants_*` can still be used to configure the database connection, but we strongly encourage using `FINERACT_HIKARI_*` with more options.
./README.md:415:- **MariaDB Connector/J** (`org.mariadb.jdbc:mariadb-java-client`) — LGPL
./README.md:416:- **MySQL Connector/J** (`com.mysql:mysql-connector-j`) — GPL with FOSS exception
./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:244:        dependency ('org.mariadb.jdbc:mariadb-java-client:3.5.8') {
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:250:        dependency 'com.mysql:mysql-connector-j:9.7.0'
./config/docker/compose/mariadb.yml:19:  mariadb:
./config/docker/compose/mariadb.yml:20:    container_name: mariadb
./config/docker/compose/mariadb.yml:21:    image: mariadb:12.2
./config/docker/compose/mariadb.yml:23:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./config/docker/compose/mariadb.yml:24:      - ${PWD}/config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./config/docker/compose/mariadb.yml:25:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./config/docker/compose/mariadb.yml:28:      - ${PWD}/config/docker/env/mysql.env
./config/docker/compose/mariadb.yml:30:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./config/docker/env/fineract-common.env:23:FINERACT_HIKARI_MINIMUM_IDLE=3
./config/docker/env/fineract-common.env:24:FINERACT_HIKARI_MAXIMUM_POOL_SIZE=10
./config/docker/env/fineract-common.env:25:FINERACT_HIKARI_IDLE_TIMEOUT=60000
./config/docker/env/fineract-common.env:26:FINERACT_HIKARI_CONNECTION_TIMEOUT=20000
./config/docker/env/fineract-common.env:27:FINERACT_HIKARI_TEST_QUERY=SELECT 1
./config/docker/env/fineract-common.env:28:FINERACT_HIKARI_AUTO_COMMIT=true
./config/docker/env/fineract-common.env:30:FINERACT_HIKARI_USERNAME=root
./config/docker/env/fineract-common.env:31:FINERACT_HIKARI_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/env/fineract-common.env:32:FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS=true
./config/docker/env/fineract-common.env:33:FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE=250
./config/docker/env/fineract-common.env:34:FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT=2048
./config/docker/env/fineract-common.env:35:FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS=true
./config/docker/env/fineract-common.env:36:FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE=true
./config/docker/env/fineract-common.env:37:FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS=true
./config/docker/env/fineract-common.env:38:FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA=true
./config/docker/env/fineract-common.env:39:FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION=true
./config/docker/env/fineract-common.env:40:FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS=true
./config/docker/env/fineract-common.env:41:FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS=false
./config/docker/env/fineract-common.env:42:FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES=true
./config/docker/env/fineract-common.env:43:FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION=true
./config/docker/env/fineract-common.env:44:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./config/docker/env/fineract-common.env:45:FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
./config/docker/env/fineract-common.env:46:FINERACT_DEFAULT_TENANTDB_TIMEZONE=Asia/Kolkata
./config/docker/env/fineract-common.env:47:FINERACT_DEFAULT_TENANTDB_IDENTIFIER=default
./config/docker/env/fineract-common.env:48:FINERACT_DEFAULT_TENANTDB_NAME=fineract_default
./config/docker/env/fineract-common.env:49:FINERACT_DEFAULT_TENANTDB_DESCRIPTION=Default Demo Tenant
./config/docker/env/fineract-common.env:50:FINERACT_DEFAULT_TENANTDB_HOSTNAME=db
./config/docker/env/fineract-common.env:51:FINERACT_DEFAULT_TENANTDB_PWD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/env/fineract-mariadb.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./config/docker/env/fineract-mariadb.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./config/docker/env/fineract-mariadb.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://db:3306/fineract_tenants
./config/docker/env/fineract-mariadb.env:23:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./config/docker/env/fineract-mariadb.env:24:FINERACT_DEFAULT_TENANTDB_PORT=3306
./config/docker/env/fineract-mariadb.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./config/docker/env/fineract-mysql.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./config/docker/env/fineract-mysql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=com.mysql.cj.jdbc.Driver
./config/docker/env/fineract-mysql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mysql://db:3306/fineract_tenants
./config/docker/env/fineract-mysql.env:23:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./config/docker/env/fineract-mysql.env:24:FINERACT_DEFAULT_TENANTDB_PORT=3306
./config/docker/env/fineract-mysql.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./config/docker/env/fineract-postgresql.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./config/docker/env/fineract-postgresql.env:24:FINERACT_HIKARI_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/env/fineract-postgresql.env:25:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./config/docker/env/fineract-postgresql.env:26:FINERACT_DEFAULT_TENANTDB_PORT=5432
./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./config/docker/env/mariadb.env:20:MARIADB_ROOT_PASSWORD=mysql
./config/docker/env/mysql.env:20:MYSQL_ROOT_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/mariadb/conf.d/mariadb_compat.cnf:16:[mysqld]
./config/docker/mysql/conf.d/server_collation.cnf:22:[mysql]
./config/docker/mysql/conf.d/server_collation.cnf:25:[mysqld]
./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./docker-compose-mariadb-test.yml:22:      file: ./config/docker/compose/mariadb.yml
./docker-compose-mariadb-test.yml:23:      service: mariadb
./docker-compose-mariadb-test.yml:68:      - ./config/docker/env/fineract-mariadb.env
./docker-compose-mariadb.yml:21:  mariadb:
./docker-compose-mariadb.yml:22:    container_name: mariadb
./docker-compose-mariadb.yml:23:    image: mariadb:12.2
./docker-compose-mariadb.yml:25:      - ./config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./docker-compose-mariadb.yml:26:      - ./config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./docker-compose-mariadb.yml:27:      - ./config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./docker-compose-mariadb.yml:30:      - ./config/docker/env/mariadb.env
./docker-compose-mariadb.yml:32:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./docker-compose-mysql-test.yml:22:      file: ./docker-compose-mysql.yml
./docker-compose-mysql-test.yml:23:      service: mysql
./docker-compose-mysql-test.yml:68:      - ./config/docker/env/fineract-mysql.env
./docker-compose-mysql.yml:21:  mysql:
./docker-compose-mysql.yml:22:    container_name: mysql
./docker-compose-mysql.yml:23:    image: mysql:8
./docker-compose-mysql.yml:25:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./docker-compose-mysql.yml:26:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./docker-compose-mysql.yml:29:      - ${PWD}/config/docker/env/mysql.env
./docker-compose-mysql.yml:31:      test: [ "CMD-SHELL", "mysqladmin ping -h 127.0.0.1 -uroot -p$${MYSQL_ROOT_PASSWORD}" ]
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:91:    void findLockIdsByLoanIdInOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:92:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:134:    void deleteByLoanIdInAndLockOwnerOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:135:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-command-jdbc/dependencies.gradle:34:            'org.postgresql:postgresql',
./fineract-command-jdbc/dependencies.gradle:54:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-command-jdbc/dependencies.gradle:55:            'com.mysql:mysql-connector-j',
./fineract-command-jdbc/dependencies.gradle:61:            'org.testcontainers:mariadb',
./fineract-command-jdbc/dependencies.gradle:62:            'org.testcontainers:mysql',
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml:42:    <changeSet author="fineract" id="command-00002" context="mysql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:25:    <changeSet author="fineract" id="command-00002" context="mysql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./fineract-command-test/dependencies.gradle:36:            'com.mysql:mysql-connector-j',
./fineract-command-test/dependencies.gradle:37:            'org.postgresql:postgresql',
./fineract-command-test/dependencies.gradle:38:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-command-test/dependencies.gradle:56:            'org.testcontainers:mariadb',
./fineract-command-test/dependencies.gradle:57:            'org.testcontainers:mysql',
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:28:import org.testcontainers.containers.MariaDBContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:29:import org.testcontainers.containers.MySQLContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:47:    protected static final MariaDBContainer<?> MARIADB_CONTAINER = new MariaDBContainer<>(DockerImageName.parse("mariadb:12.2"))
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:52:    protected static final MySQLContainer<?> MYSQL_CONTAINER = new MySQLContainer<>(DockerImageName.parse("mysql:8")).withNetwork(network)
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:58:        // mariadb(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:59:        // mysql(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:79:    protected static void mariadb(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:80:        MARIADB_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:82:        registry.add("spring.datasource.driver-class-name", MARIADB_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:83:        registry.add("spring.datasource.username", MARIADB_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:84:        registry.add("spring.datasource.password", MARIADB_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:85:        registry.add("spring.datasource.url", MARIADB_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:86:        registry.add("spring.datasource.platform", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:87:        registry.add("spring.liquibase.contexts", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:91:    protected static void mysql(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:92:        MYSQL_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:94:        registry.add("spring.datasource.driver-class-name", MYSQL_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:95:        registry.add("spring.datasource.username", MYSQL_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:96:        registry.add("spring.datasource.password", MYSQL_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:97:        registry.add("spring.datasource.url", MYSQL_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:98:        registry.add("spring.datasource.platform", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:99:        registry.add("spring.liquibase.contexts", () -> "mysql");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:128:        if ("org.postgresql.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:129:            return "jdbc:postgresql";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:131:        if ("com.mysql.cj.jdbc.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:132:            return "jdbc:mysql";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:134:        if ("org.mariadb.jdbc.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:135:            return "jdbc:mariadb";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/persistence/DatabaseSelectingPersistenceUnitPostProcessor.java:31:    private static final Map<DatabaseType, String> TARGET_DATABASE_MAP = Map.of(DatabaseType.MYSQL, TargetDatabase.MySQL,
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/PaginationHelper.java:49:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DataSourcePerTenantServiceFactory.java:103:        // https://github.com/brettwooldridge/HikariCP/wiki/MySQL-Configuration
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:55:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:68:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:83:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:93:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:101:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:115:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:125:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:135:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:145:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:155:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:165:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:176:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:186:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:196:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:283:            case MYSQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:284:                // Mariadb
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:287:                    // Mysql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:298:            case MYSQL -> " DATE_ADD(" + dateColumn + ", INTERVAL 1 DAY) ";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:312:     * For MySQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:315:     * <li>MySQL does not support array parameters, so each ID must be bound as an individual parameter.</li>
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:327:            case MYSQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:342:     * For MySQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:366:            case MYSQL -> ids.toArray();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:23:    MYSQL, //
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:27:    public boolean isMySql() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:28:        return this == MYSQL;
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:31:    private static final Map<String, DatabaseType> DRIVER_MAPPING = Map.of("org.mariadb.jdbc.Driver", DatabaseType.MYSQL,
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:64:    public boolean isMySQL() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:65:        return DatabaseType.MYSQL == currentDatabaseType.get();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:42:            return (value != null && dialect.isMySql()) ? (Boolean.TRUE.equals(value) ? 1 : 0) : super.toJdbcValueImpl(dialect, value);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:50:            return dialect.isMySql() && value instanceof Boolean ? (Boolean.TRUE.equals(value) ? 1 : 0)
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:112:    // /* *** MYSQL *** */
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:140:                // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:149:                        // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:180:        return isBooleanType() || (dialect.isMySql() && this == TINYINT);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:29:public class MySQLQueryService implements DatabaseQueryService {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:34:    public MySQLQueryService(DatabaseTypeResolver databaseTypeResolver) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:40:        return databaseTypeResolver.isMySQL();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:79:        // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:222:        if (columnType.isDecimalType()) { // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:28:    void shouldResolveBooleanTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:29:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOLEAN", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:34:    void shouldResolveBoolTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:35:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOL", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:40:    void shouldResolveBitTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:41:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BIT", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:74:    void markEventsSentOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:75:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-db/mifospltaform-tenants-first-time-install.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/mifospltaform-tenants-first-time-install.sql:95:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./fineract-db/mifospltaform-tenants-first-time-install.sql:121:(1,'default','default','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306',NULL,'root','mysql',1,5,30000,1,60,1,50,1,40,20,10,60,34000,60000);
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:57:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:69:INSERT INTO `tenants` VALUES (1,'default','Default Demo Tenant','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306','root','mysql',1);
./fineract-db/multi-tenant-demo-backups/bare-bones-demo/bk_bare_bones_demo.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/bk_mifostenant_default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/ceda/bk_ceda_trial.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/ceda/bk_core_with_custom_and_coa.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/default-demo/bk_mifostenant-default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/latam-demo/bk_latam.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/old-schema-files/0001a-mifosplatform-core-ddl-latest.sql:154:/* used to link MySql tables to Mifos X application tables for additional data needs */
./fineract-db/old-schema-files/0002-mifosx-base-reference-data-utf8.sql:20:﻿-- currency symbols may not apply through command line on windows so use a different client like mysql workbench
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:8:|FINERACT_DEFAULT_TENANTDB_HOSTNAME
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:13:|FINERACT_DEFAULT_TENANTDB_PORT
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:18:|FINERACT_DEFAULT_TENANTDB_UID
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:23:|FINERACT_DEFAULT_TENANTDB_PWD
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:24:|mysql
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:28:|FINERACT_DEFAULT_TENANTDB_CONN_PARAMS
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:33:|FINERACT_DEFAULT_TENANTDB_TIMEZONE
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:38:|FINERACT_DEFAULT_TENANTDB_IDENTIFIER
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:43:|FINERACT_DEFAULT_TENANTDB_NAME
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:48:|FINERACT_DEFAULT_TENANTDB_DESCRIPTION
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:53:|FINERACT_DEFAULT_TENANTDB_MASTER_PASSWORD
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:58:|FINERACT_DEFAULT_TENANTDB_ENCRYPTION
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:68:|FINERACT_DEFAULT_TENANTDB_RO_NAME
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:73:|FINERACT_DEFAULT_TENANTDB_RO_HOSTNAME
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:78:|FINERACT_DEFAULT_TENANTDB_RO_PORT
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:83:|FINERACT_DEFAULT_TENANTDB_RO_UID
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:88:|FINERACT_DEFAULT_TENANTDB_RO_PWD
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:93:|FINERACT_DEFAULT_TENANTDB_RO_CONN_PARAMS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:8:|FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:9:|org.mariadb.jdbc.Driver
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:13:|FINERACT_HIKARI_JDBC_URL
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:14:|jdbc:mariadb://localhost:3306/fineract_tenants
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:18:|FINERACT_HIKARI_USERNAME
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:23:|FINERACT_HIKARI_PASSWORD
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:24:|mysql
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:28:|FINERACT_HIKARI_MINIMUM_IDLE
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:33:|FINERACT_HIKARI_MAXIMUM_POOL_SIZE
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:38:|FINERACT_HIKARI_IDLE_TIMEOUT
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:43:|FINERACT_HIKARI_CONNECTION_TIMEOUT
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:48:|FINERACT_HIKARI_TEST_QUERY
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:53:|FINERACT_HIKARI_AUTO_COMMIT
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:58:|FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:63:|FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:68:|FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:73:|FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:78:|FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:83:|FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:89:|FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:94:|FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:100:|FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:105:|FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:110:|FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:115:|FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:18:|`org.mariadb.jdbc.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:19:|MySQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:21:|`com.mysql.jdbc.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:22:|MySQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:24:|`org.postgresql.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:79:* `mysql` - only set when the database is a MySQL compatible database (e.g. MariaDB)
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:111:2. Upgrading database from MySQL 5.7 as advised to Maria DB 10.6, fails. If we
./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./fineract-doc/src/docs/en/chapters/architecture/technology.adoc:11:* MySQL: http://www.oracle.com/us/products/mysql/overview/index.html
./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:80:NOTE: The binary distribution does not include MySQL Connector/J (GPL) or MariaDB Connector/J (LGPL) due to license incompatibilities with the Apache License 2.0.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:444:mysql -u root -p fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:145:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:164:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:192:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:464:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:468:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:495:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:517:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:521:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:594:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:598:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:616:mysql -u root -pmysql -e "DROP DATABASE fineract_default;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:617:mysql -u root -pmysql -e "DROP DATABASE fineract_tenants;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:639:mysql -u root -pmysql fineract_default -e "SHOW PROCESSLIST;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:642:mysql -u root -pmysql fineract_default -e "KILL <process_id>;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:704:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:709:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:714:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:719:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:18:ContainerDb_Ext(mysqlDb, "Database", "MySQL")
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:27:Rel(store, mysqlDb, "read/writes", "JDBC")
./fineract-e2e-tests-core/build.gradle:105:    testImplementation 'org.postgresql:postgresql'
./fineract-e2e-tests-core/build.gradle:106:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:50:fineract-test.db.protocol=${TESTDB_PROTOCOL:jdbc:postgresql}
./fineract-e2e-tests-runner/build.gradle:75:    testImplementation 'org.postgresql:postgresql'
./fineract-e2e-tests-runner/build.gradle:76:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:43:  <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:74:  <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:157:  <changeSet author="fineract" id="5" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:47:  <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:56:  <changeSet author="fineract" id="4" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml:31:    <changeSet author="fineract" id="2" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml:65:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:27:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:91:    <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0011_set_datetime_precision.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml:49:    <changeSet author="fineract" id="1" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:190:    <!-- Create m_loan_originator table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:191:    <changeSet id="loan-origination-011" author="fineract" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:308:    <!-- Create m_loan_originator_mapping table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:309:    <changeSet id="loan-origination-015" author="fineract" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:25:    <!-- Create m_wc_loan_originator_mapping table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:26:    <changeSet id="wc-loan-origination-001" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:25:    <changeSet author="fineract" id="1001-1" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:54:    <changeSet id="1001-4" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml:73:    <changeSet author="fineract" id="1002-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml:60:    <changeSet author="fineract" id="2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml:48:    <changeSet id="2" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml:67:    <changeSet author="fineract" id="1016-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml:47:    <changeSet author="fineract" id="1021-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml:39:    <changeSet author="fineract" id="1029-3-mysql" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml:45:    <changeSet id="2-mysql" author="fineract" context="mysql">
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml:56:    <changeSet author="fineract" id="1744116182-4-my" context="mysql">
./fineract-provider/build.gradle:184:project.ext.mysqlUser='root'
./fineract-provider/build.gradle:185:project.ext.mysqlPassword='mysql'
./fineract-provider/build.gradle:197:    driver 'org.mariadb.jdbc:mariadb-java-client'
./fineract-provider/build.gradle:198:    driver 'org.postgresql:postgresql'
./fineract-provider/build.gradle:199:    driver 'com.mysql:mysql-connector-j'
./fineract-provider/build.gradle:201:    bootRunDriver 'org.mariadb.jdbc:mariadb-java-client'
./fineract-provider/build.gradle:202:    bootRunDriver 'com.mysql:mysql-connector-j'
./fineract-provider/build.gradle:210:            it.moduleVersion.id.group != 'org.postgresql'
./fineract-provider/build.gradle:223:    description = "Creates the MariaDB Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:225:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:231:    description = "Drops the specified MariaDB database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:233:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:241:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:249:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:254:tasks.register('createMySQLDB') {
./fineract-provider/build.gradle:255:    description = "Creates the MySQL Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:257:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./fineract-provider/build.gradle:262:tasks.register('dropMySQLDB') {
./fineract-provider/build.gradle:263:    description = "Drops the specified MySQL database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:265:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./fineract-provider/build.gradle:272:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:274:        sql.execute('UPDATE fineract_tenants.tenants SET schema_server = \'localhost\', schema_server_port = \'3306\', schema_username = \'mifos\', schema_password = \'mysql\' WHERE id=1;')
./fineract-provider/build.gradle:351:        implementation 'org.postgresql:postgresql'
./fineract-provider/build.gradle:367:                    username project.ext.mysqlUser
./fineract-provider/build.gradle:368:                    password project.ext.mysqlPassword
./fineract-provider/dependencies.gradle:231:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-provider/dependencies.gradle:232:            'com.mysql:mysql-connector-j',
./fineract-provider/src/main/java/org/apache/fineract/ServerApplication.java:32: * The DataSource used is a to a "normal" external database (not use MariaDB4j). This DataSource can be configured with
./fineract-provider/src/main/java/org/apache/fineract/accounting/journalentry/service/JournalEntryRunningBalanceUpdateServiceImpl.java:126:                                                                                  // MySQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:61:        LOG.warn("- Env var 'FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME':                 {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:62:                environment.getProperty("FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:63:        LOG.warn("- Env var 'FINERACT_HIKARI_JDBC_URL':                                 {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:64:                environment.getProperty("FINERACT_HIKARI_JDBC_URL"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:65:        LOG.warn("- Env var 'FINERACT_HIKARI_USERNAME':                                 {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:66:                environment.getProperty("FINERACT_HIKARI_USERNAME"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:67:        LOG.warn("- Env var 'FINERACT_HIKARI_PASSWORD':                                 ****");
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:68:        LOG.warn("- Env var 'FINERACT_HIKARI_MINIMUM_IDLE':                             {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:69:                environment.getProperty("FINERACT_HIKARI_MINIMUM_IDLE"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:70:        LOG.warn("- Env var 'FINERACT_HIKARI_MAXIMUM_POOL_SIZE':                        {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:71:                environment.getProperty("FINERACT_HIKARI_MAXIMUM_POOL_SIZE"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:72:        LOG.warn("- Env var 'FINERACT_HIKARI_IDLE_TIMEOUT':                             {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:73:                environment.getProperty("FINERACT_HIKARI_IDLE_TIMEOUT"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:74:        LOG.warn("- Env var 'FINERACT_HIKARI_CONNECTION_TIMEOUT':                       {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:75:                environment.getProperty("FINERACT_HIKARI_CONNECTION_TIMEOUT"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:76:        LOG.warn("- Env var 'FINERACT_HIKARI_TEST_QUERY':                               {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:77:                environment.getProperty("FINERACT_HIKARI_TEST_QUERY"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:78:        LOG.warn("- Env var 'FINERACT_HIKARI_AUTO_COMMIT':                              {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:79:                environment.getProperty("FINERACT_HIKARI_AUTO_COMMIT"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:80:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS':           {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:81:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:82:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE':       {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:83:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:84:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT':  {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:85:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:86:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS':      {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:87:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:88:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE':    {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:89:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:90:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS': {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:91:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:92:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA':  {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:93:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:94:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION': {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:95:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:96:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS':     {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:97:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:98:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS':        {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:99:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:100:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES':           {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:101:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:102:        LOG.warn("- Env var 'FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION':  {}",
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:103:                environment.getProperty("FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION"));
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:146:        // https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:147:        // TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/AbandonedConnectionCleanupShutdownListener.java:49:         * AbandonedConnectionCleanupThread.shutdown(); tomcat memoroy leak with mysql connector. With Drizzle not
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/api/DatatablesApiResource.java:68:        The datatables API allows you to plug-in your own tables (MySql) that have a relationship to a Apache Fineract \
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtil.java:274:     * (MySQL/MariaDB) — quoting is required only when the column name contains a space or other character that would
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:235:                if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:263:                if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:279:            if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:842:        boolean afterChanged = after != null && databaseTypeResolver.isMySQL();
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:852:            if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:888:        String schemaSql = databaseTypeResolver.isMySQL() ? "i.TABLE_SCHEMA = SCHEMA()"
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:1090:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/ScheduledJobRunnerConfig.java:48:        // a new MariaDB incrementer that's incompatible with Spring Batch 4.x
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:21:import static org.springframework.batch.support.DatabaseType.MARIADB;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:22:import static org.springframework.batch.support.DatabaseType.MYSQL;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:32:import org.springframework.jdbc.support.incrementer.MySQLMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:46:     * HSQL, MySQL, SQL Server and Sybase), and should be fine for use with Spring Batch meta data as long as the
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:59:        if (databaseType == MYSQL || databaseType == MARIADB) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:60:            MySQLMaxValueIncrementer mySQLMaxValueIncrementer = new MySQLMaxValueIncrementer(dataSource, incrementerName,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:62:            mySQLMaxValueIncrementer.setUseNewConnection(true);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:63:            return mySQLMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/domain/JobExecutionRepository.java:192:            } else if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/aggregationjob/JournalEntryAggregationJobReader.java:85:        String aggregateFunction = databaseTypeResolver.isMySQL()
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:59:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:77:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:30:    public static final String MYSQL_DATE_FORMAT = "yyyy-MM-dd";
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:33:     * get the current date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:40:     * get the yesterday's date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:47:     * get the tomorrow's date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:403:                || containsDuplicateShortnameErrorForMySQL(realCause)) {
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:422:    private static boolean containsDuplicateShortnameErrorForMySQL(Throwable realCause) {
./fineract-provider/src/main/resources/application.properties:55:fineract.tenant.host=${FINERACT_DEFAULT_TENANTDB_HOSTNAME:localhost}
./fineract-provider/src/main/resources/application.properties:56:fineract.tenant.port=${FINERACT_DEFAULT_TENANTDB_PORT:5432}
./fineract-provider/src/main/resources/application.properties:57:fineract.tenant.username=${FINERACT_DEFAULT_TENANTDB_UID:root}
./fineract-provider/src/main/resources/application.properties:58:fineract.tenant.password=${FINERACT_DEFAULT_TENANTDB_PWD:postgres}
./fineract-provider/src/main/resources/application.properties:59:fineract.tenant.parameters=${FINERACT_DEFAULT_TENANTDB_CONN_PARAMS:}
./fineract-provider/src/main/resources/application.properties:60:fineract.tenant.timezone=${FINERACT_DEFAULT_TENANTDB_TIMEZONE:Asia/Kolkata}
./fineract-provider/src/main/resources/application.properties:61:fineract.tenant.identifier=${FINERACT_DEFAULT_TENANTDB_IDENTIFIER:default}
./fineract-provider/src/main/resources/application.properties:62:fineract.tenant.name=${FINERACT_DEFAULT_TENANTDB_NAME:fineract_default}
./fineract-provider/src/main/resources/application.properties:63:fineract.tenant.description=${FINERACT_DEFAULT_TENANTDB_DESCRIPTION:Default Demo Tenant}
./fineract-provider/src/main/resources/application.properties:64:fineract.tenant.master-password=${FINERACT_DEFAULT_TENANTDB_MASTER_PASSWORD:fineract}
./fineract-provider/src/main/resources/application.properties:65:fineract.tenant.encrytion=${FINERACT_DEFAULT_TENANTDB_ENCRYPTION:"AES/CBC/PKCS5Padding"}
./fineract-provider/src/main/resources/application.properties:67:fineract.tenant.read-only-host=${FINERACT_DEFAULT_TENANTDB_RO_HOSTNAME:}
./fineract-provider/src/main/resources/application.properties:68:fineract.tenant.read-only-port=${FINERACT_DEFAULT_TENANTDB_RO_PORT:}
./fineract-provider/src/main/resources/application.properties:69:fineract.tenant.read-only-username=${FINERACT_DEFAULT_TENANTDB_RO_UID:}
./fineract-provider/src/main/resources/application.properties:70:fineract.tenant.read-only-password=${FINERACT_DEFAULT_TENANTDB_RO_PWD:}
./fineract-provider/src/main/resources/application.properties:71:fineract.tenant.read-only-parameters=${FINERACT_DEFAULT_TENANTDB_RO_CONN_PARAMS:}
./fineract-provider/src/main/resources/application.properties:72:fineract.tenant.read-only-name=${FINERACT_DEFAULT_TENANTDB_RO_NAME:}
./fineract-provider/src/main/resources/application.properties:471:spring.datasource.hikari.driverClassName=${FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME:org.postgresql.Driver}
./fineract-provider/src/main/resources/application.properties:472:spring.datasource.hikari.jdbcUrl=${FINERACT_HIKARI_JDBC_URL:jdbc:postgresql://localhost:5432/fineract_tenants}
./fineract-provider/src/main/resources/application.properties:473:spring.datasource.hikari.username=${FINERACT_HIKARI_USERNAME:root}
./fineract-provider/src/main/resources/application.properties:474:spring.datasource.hikari.password=${FINERACT_HIKARI_PASSWORD:postgres}
./fineract-provider/src/main/resources/application.properties:475:spring.datasource.hikari.minimumIdle=${FINERACT_HIKARI_MINIMUM_IDLE:3}
./fineract-provider/src/main/resources/application.properties:476:spring.datasource.hikari.maximumPoolSize=${FINERACT_HIKARI_MAXIMUM_POOL_SIZE:10}
./fineract-provider/src/main/resources/application.properties:477:spring.datasource.hikari.idleTimeout=${FINERACT_HIKARI_IDLE_TIMEOUT:60000}
./fineract-provider/src/main/resources/application.properties:478:spring.datasource.hikari.connectionTimeout=${FINERACT_HIKARI_CONNECTION_TIMEOUT:20000}
./fineract-provider/src/main/resources/application.properties:479:spring.datasource.hikari.leakDetectionThreshold=${FINERACT_HIKARI_LEAK_DETECTION_THRESHOLD:0}
./fineract-provider/src/main/resources/application.properties:480:spring.datasource.hikari.connectionTestquery=${FINERACT_HIKARI_TEST_QUERY:SELECT 1}
./fineract-provider/src/main/resources/application.properties:481:spring.datasource.hikari.autoCommit=${FINERACT_HIKARI_AUTO_COMMIT:true}
./fineract-provider/src/main/resources/application.properties:482:spring.datasource.hikari.transactionIsolation=${FINERACT_HIKARI_TRANSACTION_ISOLATION:TRANSACTION_REPEATABLE_READ}
./fineract-provider/src/main/resources/application.properties:483:spring.datasource.hikari.dataSourceProperties['cachePrepStmts']=${FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS:true}
./fineract-provider/src/main/resources/application.properties:484:spring.datasource.hikari.dataSourceProperties['prepStmtCacheSize']=${FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE:250}
./fineract-provider/src/main/resources/application.properties:485:spring.datasource.hikari.dataSourceProperties['prepStmtCacheSqlLimit']=${FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT:2048}
./fineract-provider/src/main/resources/application.properties:486:spring.datasource.hikari.dataSourceProperties['useServerPrepStmts']=${FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS:true}
./fineract-provider/src/main/resources/application.properties:487:spring.datasource.hikari.dataSourceProperties['useLocalSessionState']=${FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE:true}
./fineract-provider/src/main/resources/application.properties:488:spring.datasource.hikari.dataSourceProperties['rewriteBatchedStatements']=${FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS:true}
./fineract-provider/src/main/resources/application.properties:489:spring.datasource.hikari.dataSourceProperties['cacheResultSetMetadata']=${FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA:true}
./fineract-provider/src/main/resources/application.properties:490:spring.datasource.hikari.dataSourceProperties['cacheServerConfiguration']=${FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION:true}
./fineract-provider/src/main/resources/application.properties:491:spring.datasource.hikari.dataSourceProperties['elideSetAutoCommits']=${FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS:true}
./fineract-provider/src/main/resources/application.properties:492:spring.datasource.hikari.dataSourceProperties['maintainTimeStats']=${FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS:false}
./fineract-provider/src/main/resources/application.properties:493:# https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./fineract-provider/src/main/resources/application.properties:494:# TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./fineract-provider/src/main/resources/application.properties:495:spring.datasource.hikari.dataSourceProperties['logSlowQueries']=${FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES:true}
./fineract-provider/src/main/resources/application.properties:496:spring.datasource.hikari.dataSourceProperties['dumpQueriesOnException']=${FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION:true}
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:25:    <property name="current_date" value="CURDATE()" context="mysql"/>
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:28:    <property name="uuid" value="uuid()" context="mysql"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0001_initial_schema.xml:42:            <column defaultValue="mysql" name="schema_password" type="VARCHAR(100)">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml:38:        <sql dbms="mysql,mariadb">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0011_standardize_character_set_and_collation.xml:26:        <sql dbms="mysql,mariadb">ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;</sql>
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8837:    <changeSet author="fineract" id="883-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8843:    <changeSet author="fineract" id="884-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12014:    <changeSet author="fineract" id="40-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12481:    <changeSet author="fineract" id="41-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml:28:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:24:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:247:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml:47:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:26:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:58:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:91:    <changeSet author="fineract" id="7" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:117:    <changeSet id="11" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml:107:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:26:    <changeSet id="client-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:45:    <changeSet id="loan-7" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:64:    <changeSet id="loan-transaction-13" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:83:    <changeSet author="fineract" id="client-transaction-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:122:    <changeSet id="client-transaction-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:144:    <changeSet author="fineract" id="floating-rate-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:170:    <changeSet id="floating-rate-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:193:    <changeSet author="fineract" id="floating-rate-period-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:219:    <changeSet id="floating-rate-period-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:26:    <changeSet author="fineract" id="journal-entry-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:57:    <changeSet id="journal-entry-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0029_add_delinquency_buckets.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:25:    <changeSet author="fineract" id="business_date-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:56:    <changeSet id="business_date-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:25:    <changeSet author="fineract" id="client_identifier-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:56:    <changeSet id="client_identifier-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:25:    <changeSet author="fineract" id="loan_repayment_schedule-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:56:    <changeSet id="loan_repayment_schedule-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:77:    <changeSet author="fineract" id="loan_repayment_schedule_history-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:89:    <changeSet id="loan_repayment_schedule_history-2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:25:    <changeSet author="fineract" id="note-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:56:    <changeSet id="note-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:25:    <changeSet author="fineract" id="calendar-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:56:    <changeSet id="calendar-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:25:    <changeSet author="fineract" id="portfolio_command_source-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:40:    <changeSet id="portfolio_command_source-3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0042_table_report_query_fix.xml:26:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0044_table_report_query_fix.xml:26:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0045_external_event_table_data_binary.xml:29:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0048_rework_loan_account_locks.xml:34:    <changeSet author="fineract" id="10" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0052_loan_transaction_chargeback.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:54:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:41:   <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0073_add_result_status_code_to_command_source.xml:32:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:36:    <changeSet author="fineract" id="22" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:48:    <changeSet author="fineract" id="3" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:60:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:72:    <changeSet author="fineract" id="25" context="mysql" runOnChange="true">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:85:    <changeSet author="fineract" id="6" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:99:    <changeSet author="fineract" id="27" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0096_modify_created_and_sent_at_date_external_events.xml:35:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0103_modify_parameter_json_column_custom_job_parameters.xml:36:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:32:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:95:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:97:            org/springframework/batch/core/migration/5.0/migration-mysql.sql
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:58:    <changeSet author="fineract" id="1" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:71:    <changeSet author="fineract" id="2" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:82:    <changeSet author="fineract" id="3" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0117_set_datetime_precision.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:48:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:102:    <changeSet id="3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:120:    <changeSet id="4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:138:    <changeSet id="5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:156:    <changeSet id="6" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:174:    <changeSet id="7" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:192:    <changeSet id="8" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0136_loan_reaging_parameters.xml:47:    <changeSet id="2-mysql" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0146_add_final_constraints.xml:28:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:54:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:59:    <changeSet id="3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:109:    <changeSet author="fineract" id="6" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0162_add_additional_audit_fields_to_term_variations.xml:58:    <changeSet author="fineract" id="3" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0167_create_m_calendar_instance_index.xml:36:    <changeSet author="fineract" id="1" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:56:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:111:    <changeSet author="fineract" id="5" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0177_acc_journal_entry_index.xml:35:    <changeSet author="fineract" id="2-mysql" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:56:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:111:    <changeSet author="fineract" id="5" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0192_create_loan_approved_amount_history.xml:45:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:55:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:117:    <changeSet id="5" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:137:    <changeSet id="7" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:157:    <changeSet id="9" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:116:    <changeSet id="6" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:165:    <changeSet id="7" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:175:    <changeSet id="8" author="fineract"  context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:226:    <changeSet id="9" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:236:    <changeSet id="10" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:256:    <changeSet id="12" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:276:    <changeSet id="14" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:296:    <changeSet id="16" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:316:    <changeSet id="18" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:336:    <changeSet id="20" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0204_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_buybacks.xml:1573:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0206_transaction_summary_with_asset_owner_classification_name_bug_fix.xml:1572:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0209_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_asset_sales.xml:1572:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0213_transaction_summary_adding_originators.xml:1336:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0214_trial_balance_summary_adding_originators.xml:25:    <changeSet author="fineract" id="1771416501209-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0215_transaction_summary_reports_add_buydown_fee_types.xml:1336:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0218_standardize_character_set_and_collation.xml:26:        <sql dbms="mysql,mariadb">ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;</sql>
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0221_transaction_summary_reports_fix_after_originator_details.xml:1337:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0222_transaction_summary_reports_fix_after_originator_details.xml:1337:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0223_trial_balance_summary_rename_originators_column.xml:25:    <changeSet author="fineract" id="1771416501209-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0226_trial_balance_summary_fix_originator_join_conditions.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0229_trial_balance_summary_fix_empty_space.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0230_add_forgot_password.xml:24:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0233_backfill_repayment_start_date_type_on_loan.xml:26:    <changeSet author="fineract" id="0233-step-2-backfill-repayment-start-date-type-mysql-mariadb" dbms="mysql,mariadb"
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0235_transaction_summary_reports_buydown_fee_allocation.xml:1337:    <changeSet author="fineract" id="0235-buydown-fee-allocation-asset-owner-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0236_transaction_summary_reports_fix_for_cap_income_amortization_duplicates.xml:1367:    <changeSet author="fineract" id="0236-fix-cap-income-amortization-duplicates-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0237_trial_balance_summary_report_update_originator_inline_join.xml:26:    <changeSet author="fineract" id="0237-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0238_transaction_summary_report_update_originator_inline_join.xml:1348:    <changeSet author="fineract" id="0238-2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:26:    <changeSet author="fineract" id="1" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:34:    <changeSet author="fineract" id="2" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:41:    <changeSet author="fineract" id="3" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:52:    <changeSet author="fineract" id="5" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:60:    <changeSet author="fineract" id="6" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:68:    <changeSet author="fineract" id="7" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:76:    <changeSet author="fineract" id="8" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:84:    <changeSet author="fineract" id="9" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:92:    <changeSet author="fineract" id="10" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:100:    <changeSet author="fineract" id="11" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:108:    <changeSet author="fineract" id="12" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:116:    <changeSet author="fineract" id="13" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:124:    <changeSet author="fineract" id="14" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:132:    <changeSet author="fineract" id="16" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:140:    <changeSet author="fineract" id="17" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_update_m_tellers_unique_key.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/sql/migrations/sample_data/barebones_db.sql:22:-- Server version:               5.6.33-log - MySQL Community Server (GPL)
./fineract-provider/src/main/resources/sql/migrations/sample_data/load_sample_data.sql:22:-- Server version:               5.6.33-log - MySQL Community Server (GPL)
./fineract-provider/src/main/resources/static/legacy-docs/apiLive.htm:36317:						(MySql) that have a relationship to a Apache Fineract core table. For
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:63:    void testRetrieveAllPendingWithMySQL() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:67:        // Simulate MySQL environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:68:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:79:        // Verify MySQL specific syntax (LIMIT 10)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:80:        assertTrue(executedSql.contains("LIMIT 0,10"), "SQL should contain MySQL LIMIT clause: " + executedSql);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:89:        when(databaseTypeResolver.isMySQL()).thenReturn(false);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:126:        // Simulate MySQL environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:127:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:137:        // Verify MySQL specific syntax (LIMIT 1)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:138:        assertTrue(executedSql.contains("LIMIT 0,1"), "SQL should contain MySQL LIMIT 1 clause");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:68:    public static final String MASTER_DB_JDBC_URL = "jdbc:postgresql://" + MASTER_DB_SERVER + ":" + MASTER_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:77:    public static final String READONLY_DB_JDBC_URL = "jdbc:postgresql://" + READONLY_DB_SERVER + ":" + READONLY_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:86:    public static final String MASTER_DB_DRIVER_CLASS_NAME = "org.postgresql.Driver";
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:133:        given(databaseMetaData.getURL()).willReturn("jdbc:postgresql://localhost:5432/fineract_tenants");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:223:        dataSource.setDriverClassName("org.postgresql.Driver");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:200:        when(searchUtil.findFiltered(any(), any())).thenReturn(ResultsetColumnHeaderData.basic("id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:231:        headers.add(ResultsetColumnHeaderData.basic("id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:232:        headers.add(ResultsetColumnHeaderData.basic("loan_id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:240:        headers.add(ResultsetColumnHeaderData.basic("client_id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:241:        headers.add(ResultsetColumnHeaderData.basic("Gender_cd_Question", "int", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:242:        headers.add(ResultsetColumnHeaderData.basic("Some Decimal", "decimal", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:243:        headers.add(ResultsetColumnHeaderData.basic("Birth Date", "date", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:193:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:256:    void testCreateDatatableUsesUtf8mb4UnicodeCiForMySql() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:278:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:279:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:299:                "MySQL table creation must include utf8mb4 charset and utf8mb4_unicode_ci collation");
./fineract-provider/src/test/resources/application-test.properties:39:fineract.tenant.password=mysql
./fineract-provider/src/test/resources/application-test.properties:299:spring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver
./fineract-provider/src/test/resources/application-test.properties:300:spring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants
./fineract-provider/src/test/resources/application-test.properties:302:spring.datasource.hikari.password=mysql
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:64:      | ["conv('a',16,2)=conv('a',16,2)" ,"MYSQL"]                               | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:65:      | ["connection_id()=connection_id()" ,"MYSQL"]                             | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:66:      | ["crc32('MySQL')=crc32('MySQL')" ,"MYSQL"]                               | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-security/dependencies.gradle:29:    implementation 'org.postgresql:postgresql'
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:26:import org.postgresql.core.Utils;
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:44:        if (databaseTypeResolver.isMySQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:45:            return escapeMySQLLiteral(literal);
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:60:     * Escapes a string literal for MySQL/MariaDB using native MySQL standard escaping rules. This method replaces the
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:63:     * According to MySQL documentation, the following characters need to be escaped: - Single quote (') -> \' - Double
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:69:     * @return the escaped string literal safe for MySQL/MariaDB SQL queries
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:71:    private String escapeMySQLLiteral(String literal) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:137:        if (databaseTypeResolver.isMySQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:138:            // MySQL/MariaDB uses backticks for identifier quoting
./fineract-war/setenv.sh:22:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./fineract-war/setenv.sh:23:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME="org.mariadb.jdbc.Driver"
./fineract-war/setenv.sh:24:export FINERACT_HIKARI_JDBC_URL="jdbc:mariadb://fineractmysql:3306/fineract_tenants"
./fineract-war/setenv.sh:25:export FINERACT_HIKARI_USERNAME="root"
./fineract-war/setenv.sh:26:export FINERACT_HIKARI_PASSWORD="skdcnwauicn2ucnaecasdsajdnizucawencascdca"
./fineract-war/setenv.sh:28:export FINERACT_HIKARI_MINIMUM_IDLE="3"
./fineract-war/setenv.sh:29:export FINERACT_HIKARI_MAXIMUM_POOL_SIZE="10"
./fineract-war/setenv.sh:30:export FINERACT_HIKARI_IDLE_TIMEOUT="60000"
./fineract-war/setenv.sh:31:export FINERACT_HIKARI_CONNECTION_TIMEOUT="20000"
./fineract-war/setenv.sh:32:export FINERACT_HIKARI_TEST_QUERY="SELECT 1"
./fineract-war/setenv.sh:33:export FINERACT_HIKARI_AUTO_COMMIT="true"
./fineract-war/setenv.sh:34:export FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS="true"
./fineract-war/setenv.sh:35:export FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE="250"
./fineract-war/setenv.sh:36:export FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT="2048"
./fineract-war/setenv.sh:37:export FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS="true"
./fineract-war/setenv.sh:38:export FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE="true"
./fineract-war/setenv.sh:39:export FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS="true"
./fineract-war/setenv.sh:40:export FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA="true"
./fineract-war/setenv.sh:41:export FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION="true"
./fineract-war/setenv.sh:42:export FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS="true"
./fineract-war/setenv.sh:43:export FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS="false"
./fineract-war/setenv.sh:44:export FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES="true"
./fineract-war/setenv.sh:45:export FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION="true"
./fineract-war/setenv.sh:46:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./fineract-war/setenv.sh:47:export FINERACT_DEFAULT_TENANTDB_HOSTNAME="fineractmysql"
./fineract-war/setenv.sh:48:export FINERACT_DEFAULT_TENANTDB_PORT="3306"
./fineract-war/setenv.sh:49:export FINERACT_DEFAULT_TENANTDB_UID="root"
./fineract-war/setenv.sh:50:export FINERACT_DEFAULT_TENANTDB_PWD="skdcnwauicn2ucnaecasdsajdnizucawencascdca"
./fineract-war/setenv.sh:51:export FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=""
./fineract-war/setenv.sh:52:export FINERACT_DEFAULT_TENANTDB_TIMEZONE="Asia/Kolkata"
./fineract-war/setenv.sh:53:export FINERACT_DEFAULT_TENANTDB_IDENTIFIER="default"
./fineract-war/setenv.sh:54:export FINERACT_DEFAULT_TENANTDB_NAME="fineract_default"
./fineract-war/setenv.sh:55:export FINERACT_DEFAULT_TENANTDB_DESCRIPTION="Default Demo Tenant"
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:142:    <!-- Add UTC datetime columns for audit fields (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:143:    <changeSet author="fineract" id="wclp-0001-4" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:49:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:50:    <changeSet author="fineract" id="wcl-0002-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:110:    <!-- Add UTC datetime columns for m_wc_loan_balance (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:111:    <changeSet author="fineract" id="wcl-0005-1-balance-utc-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:184:    <!-- Add UTC datetime columns for audit on payment allocation rule (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:185:    <changeSet author="fineract" id="wcl-0005-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:244:    <!-- Add UTC datetime columns for m_wc_loan_note (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:245:    <changeSet author="fineract" id="wcl-0005-5-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0008_delinquency_for_working_capital_loans.xml:76:    <changeSet author="fineract" id="create-m-delinquency-payment-rule-table-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0009_wc_loan_amortization_model.xml:65:    <changeSet author="fineract" id="wcl-0008-4-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:70:    <changeSet author="fineract" id="wcl-0008-2-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:206:    <changeSet author="fineract" id="wcl-0008-11-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:78:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:79:    <changeSet author="fineract" id="wcl-0014-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:58:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:59:    <changeSet author="fineract" id="wcl-0015-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:81:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:82:    <changeSet author="fineract" id="1774944425269-1" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:64:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:65:    <changeSet author="fineract" id="wcl-0025-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:65:    <changeSet id="wclp-0028-2-add-wc-delinquency-utc-columns-mysql" author="fineract" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0034_wc_loan_discount_transaction.xml:90:    <changeSet id="1776424466408-1" author="fineract" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0036_wc_loan_period_payment_rate_change.xml:64:    <changeSet author="fineract" id="wcl-0036-2-audit-columns-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0042_wc_loan_charge.xml:87:    <changeSet author="fineract" id="1779376048661-1" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:56:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:57:    <changeSet author="fineract" id="wcl-0045-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0047_wc_loan_near_breach_action.xml:54:    <changeSet author="fineract" id="wcl-0045-2-audit-columns-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0049_wc_loan_breach_reset.xml:54:    <changeSet author="fineract" id="wcl-0049-4" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0063_wc_loan_charge_off.xml:41:            <!-- INT (not BIGINT) to match m_code_value.id: MySQL requires identical types on FK columns. -->
./integration-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./integration-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./integration-tests/build.gradle:71:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./integration-tests/build.gradle:72:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./integration-tests/build.gradle:73:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/build.gradle:78:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:352:     * UC5: Test database-specific escaping through API behavior for MySQL/MariaDB
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:355:    void uc5_testMySQLEscapingThroughAPI() {
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:356:        log.info("Testing MySQL/MariaDB escaping behavior through API");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:358:        // Test MySQL special characters in parameters
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:372:            log.info("MySQL/MariaDB special characters safely escaped");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:376:                    "Should not get SQL syntax error for MySQL escaping test. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:380:            log.info("MySQL/MariaDB escaping prevented SQL injection with validation error");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/OfficeTest.java:117:     * <li>MySQL/MariaDB dual-table probe</li>
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/OfficeTest.java:135:     * Without the whitelist fix, orderBy input is concatenated into SQL before ColumnValidator runs, so MariaDB
./kubernetes/fineract-server-deployment.yml:60:          command: ['sh', '-c', 'echo -e "Checking for the availability of MYSQL server deployment"; while ! nc -z "fineractmysql" 3306; do sleep 1; printf "-"; done; echo -e " >> MYSQL server has started";']
./kubernetes/fineract-server-deployment.yml:90:        - name: FINERACT_HIKARI_DRIVER_CLASS_NAME
./kubernetes/fineract-server-deployment.yml:91:          value: org.mariadb.jdbc.Driver
./kubernetes/fineract-server-deployment.yml:92:        - name: FINERACT_HIKARI_JDBC_URL
./kubernetes/fineract-server-deployment.yml:93:          value: jdbc:mariadb://fineractmysql:3306/fineract_tenants
./kubernetes/fineract-server-deployment.yml:94:        - name: FINERACT_HIKARI_USERNAME
./kubernetes/fineract-server-deployment.yml:99:        - name: FINERACT_HIKARI_PASSWORD
./kubernetes/fineract-server-deployment.yml:104:        - name: FINERACT_DEFAULT_TENANTDB_HOSTNAME
./kubernetes/fineract-server-deployment.yml:105:          value: fineractmysql
./kubernetes/fineract-server-deployment.yml:106:        - name: FINERACT_DEFAULT_TENANTDB_PORT
./kubernetes/fineract-server-deployment.yml:108:        - name: FINERACT_DEFAULT_TENANTDB_UID
./kubernetes/fineract-server-deployment.yml:113:        - name: FINERACT_DEFAULT_TENANTDB_PWD
./kubernetes/fineract-server-deployment.yml:118:        - name: FINERACT_DEFAULT_TENANTDB_CONN_PARAMS
./kubernetes/fineractmysql-configmap.yml:23:  name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:23:  name: fineractmysql-pv-volume
./kubernetes/fineractmysql-deployment.yml:40:  name: fineractmysql-pv-claim
./kubernetes/fineractmysql-deployment.yml:56:  name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:64:    tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:74:  name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:79:      tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:86:        tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:89:        - image: mariadb:12.2
./kubernetes/fineractmysql-deployment.yml:90:          name: mysql
./kubernetes/fineractmysql-deployment.yml:101:            - name: MARIADB_ROOT_PASSWORD
./kubernetes/fineractmysql-deployment.yml:108:              command: ["sh","-c","mariadb -uroot -p${MARIADB_ROOT_PASSWORD} -e 'SELECT 1'"]
./kubernetes/fineractmysql-deployment.yml:116:                - mariadb -uroot -p${MARIADB_ROOT_PASSWORD} -e 'SELECT 1'
./kubernetes/fineractmysql-deployment.yml:122:              name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:124:            - name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:126:            - name: fineractmysql-persistent-storage
./kubernetes/fineractmysql-deployment.yml:127:              mountPath: /var/lib/mysql/
./kubernetes/fineractmysql-deployment.yml:129:        - name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:131:            name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:132:        - name: fineractmysql-persistent-storage
./kubernetes/fineractmysql-deployment.yml:134:            claimName: fineractmysql-pv-claim
./kubernetes/kubectl-shutdown.sh:29:echo "Deleting fineractmysql..."
./kubernetes/kubectl-shutdown.sh:30:kubectl delete -f fineractmysql-deployment.yml --ignore-not-found=true
./kubernetes/kubectl-shutdown.sh:31:kubectl delete -f fineractmysql-configmap.yml --ignore-not-found=true
./kubernetes/kubectl-startup.sh:25:kubectl apply -f fineractmysql-configmap.yml
./kubernetes/kubectl-startup.sh:28:echo "Starting fineractmysql..."
./kubernetes/kubectl-startup.sh:29:kubectl apply -f fineractmysql-deployment.yml
./kubernetes/kubectl-startup.sh:31:echo "Waiting for fineractmysql to be ready..."
./kubernetes/kubectl-startup.sh:32:kubectl wait --for=condition=ready pod -l tier=fineractmysql --timeout=300s
./oauth2-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./oauth2-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./oauth2-tests/build.gradle:67:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./oauth2-tests/build.gradle:68:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./oauth2-tests/build.gradle:69:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./oauth2-tests/build.gradle:74:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./scripts/check-liquibase-ddl-safety.sh:312:    # MySQL DATETIME defaults to precision 0. Use DATETIME(6) explicitly in
./scripts/check-liquibase-ddl-safety.sh:317:            "Use DATETIME(6) instead of DATETIME; MySQL DATETIME defaults to precision 0" \
./scripts/check-liquibase-ddl-safety.sh:324:            "Use DATETIME(6) instead of DATETIME in raw SQL blocks; MySQL DATETIME defaults to precision 0" \
./scripts/check-liquibase-ddl-safety.sh:482:    MD_REPORT+="- **Instead of DATETIME**: Use \`DATETIME(6)\` to preserve MySQL microsecond precision"$'\n'
./twofactor-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./twofactor-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./twofactor-tests/build.gradle:64:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./twofactor-tests/build.gradle:65:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./twofactor-tests/build.gradle:66:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./twofactor-tests/build.gradle:71:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./fix-fineract.sh:20:echo "=== 4. Attente que MariaDB soit opérationnelle sur le port 3306 ==="
./fix-fineract.sh:21:until docker compose exec fineract-db mariadb-admin ping -h localhost --silent 2>/dev/null; do
./fix-fineract.sh:22:    echo "En attente de l'initialisation complète de MariaDB..."
./fix-fineract.sh:26:echo "✔ MariaDB est prête et accepte les connexions !"
./docker-compose.yml.mariadb-backup:4:    image: mariadb:10.9
./docker-compose.yml.mariadb-backup:7:      MARIADB_ROOT_PASSWORD: mysql
./docker-compose.yml.mariadb-backup:8:      MARIADB_DATABASE: fineract_tenants
./docker-compose.yml.mariadb-backup:9:      MARIADB_USER: fineract
./docker-compose.yml.mariadb-backup:10:      MARIADB_PASSWORD: fineract
./docker-compose.yml.mariadb-backup:12:      - fineract_db_data:/var/lib/mysql
./docker-compose.yml.mariadb-backup:16:      test: ["CMD", "mysqladmin", "ping", "-h", "localhost", "-u", "root", "-pmysql"]
./docker-compose.yml.mariadb-backup:30:      - FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./docker-compose.yml.mariadb-backup:31:      - FINERACT_DEFAULT_TENANTDB_PORT=3306
./docker-compose.yml.mariadb-backup:32:      - FINERACT_DEFAULT_TENANTDB_UID=root
./docker-compose.yml.mariadb-backup:33:      - FINERACT_DEFAULT_TENANTDB_PWD=mysql
./docker-compose.yml.mariadb-backup:34:      - FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
./docker-compose.yml.mariadb-backup:35:      - FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC
./docker-compose.yml:28:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./docker-compose.yml:29:      FINERACT_DEFAULT_TENANTDB_PORT: 5432
./docker-compose.yml:30:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./docker-compose.yml:31:      FINERACT_DEFAULT_TENANTDB_PWD: postgres
./docker-compose.yml:32:      FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./docker-compose.yml:33:      FINERACT_DEFAULT_TENANTDB_TIMEZONE: UTC
./docker-compose.yml:34:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./docker-compose.yml:35:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./fineract-audit.sh:149:        | grep -Ei 'FINERACT|HIKARI|TENANTDB|JDBC|DATASOURCE' \
./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./fineract-audit.sh:452:section "MARIADB LEGACY CONFIGURATION"
./fineract-audit.sh:458:    'fineractmysql|jdbc:mariadb|org\.mariadb|MARIADB|mysql' \
./fineract-audit.sh:468:    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
./fineract-audit.sh:526:    docker-compose.yml.mariadb-backup \
./fineract-audit.sh:630:    | grep -Ei 'FINERACT_HIKARI_DRIVER|FINERACT_HIKARI_JDBC_URL' \
./fineract-audit.sh:634:echo "[A5] Detecting legacy MariaDB configuration..."
./fineract-audit.sh:636:MARIADB_COUNT="$(
./fineract-audit.sh:641:        'jdbc:mariadb|fineractmysql|org\.mariadb' \
./fineract-audit.sh:645:echo "Repository files containing MariaDB configuration: $MARIADB_COUNT"
./fineract-audit.sh:703:L9 = Legacy MariaDB/MySQL configuration collision
./audit-fineract-20260816_101006/REPORT.md:111:?? docker-compose.yml.mariadb-backup
./audit-fineract-20260816_101006/REPORT.md:149:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./audit-fineract-20260816_101006/REPORT.md:150:      FINERACT_DEFAULT_TENANTDB_PORT: 5432
./audit-fineract-20260816_101006/REPORT.md:151:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:152:      FINERACT_DEFAULT_TENANTDB_PWD: ***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:153:      FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:154:      FINERACT_DEFAULT_TENANTDB_TIMEZONE: UTC
./audit-fineract-20260816_101006/REPORT.md:155:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:156:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:167:./docker-compose-mariadb-test.yml
./audit-fineract-20260816_101006/REPORT.md:168:./docker-compose-mariadb.yml
./audit-fineract-20260816_101006/REPORT.md:169:./docker-compose-mysql-test.yml
./audit-fineract-20260816_101006/REPORT.md:170:./docker-compose-mysql.yml
./audit-fineract-20260816_101006/REPORT.md:245:FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
./audit-fineract-20260816_101006/REPORT.md:246:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:247:FINERACT_DEFAULT_TENANTDB_PORT=5432
./audit-fineract-20260816_101006/REPORT.md:248:FINERACT_DEFAULT_TENANTDB_PWD=***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:249:FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC
./audit-fineract-20260816_101006/REPORT.md:250:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:251:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:252:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:260:FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=
./audit-fineract-20260816_101006/REPORT.md:261:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:262:FINERACT_DEFAULT_TENANTDB_PORT=5432
./audit-fineract-20260816_101006/REPORT.md:263:FINERACT_DEFAULT_TENANTDB_PWD=***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:264:FINERACT_DEFAULT_TENANTDB_TIMEZONE=UTC
./audit-fineract-20260816_101006/REPORT.md:265:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:266:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:267:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1163:2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1164:2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1165:2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1166:2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1167:2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1168:2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1169:2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1170:2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1299:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1300:	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1301:	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1302:	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1303:	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1304:	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1305:	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1306:	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1425:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:1435:./.github/workflows/build-docker.yml:21:          - db_type: mariadb
./audit-fineract-20260816_101006/REPORT.md:1436:./.github/workflows/build-mariadb.yml:1:name: Fineract Docker & Unit- & Integration tests - MariaDB
./audit-fineract-20260816_101006/REPORT.md:1437:./.github/workflows/build-mariadb.yml:14:    name: MariaDB Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:1438:./.github/workflows/build-mariadb.yml:29:      COMPOSE_FILE: docker-compose-mariadb-test.yml
./audit-fineract-20260816_101006/REPORT.md:1439:./.github/workflows/build-mariadb.yml:30:      DOCKER_LOG_DIR: ci-logs/mariadb-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:1440:./.github/workflows/build-mariadb.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1441:./.github/workflows/build-mariadb.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1442:./.github/workflows/build-mariadb.yml:209:          name: test-results-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1443:./.github/workflows/build-mariadb.yml:235:          name: server-logs-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1444:./.github/workflows/build-mysql.yml:1:name: Fineract Docker & Unit- & Integration tests - MySQL
./audit-fineract-20260816_101006/REPORT.md:1445:./.github/workflows/build-mysql.yml:14:    name: MySQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:1446:./.github/workflows/build-mysql.yml:29:      COMPOSE_FILE: docker-compose-mysql-test.yml
./audit-fineract-20260816_101006/REPORT.md:1447:./.github/workflows/build-mysql.yml:30:      DOCKER_LOG_DIR: ci-logs/mysql-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:1448:./.github/workflows/build-mysql.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1449:./.github/workflows/build-mysql.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1450:./.github/workflows/build-mysql.yml:209:          name: test-results-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1451:./.github/workflows/build-mysql.yml:235:          name: server-logs-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1452:./.github/workflows/full-build-ci.yml:88:  run-integrations-tests-on-mysql:
./audit-fineract-20260816_101006/REPORT.md:1453:./.github/workflows/full-build-ci.yml:90:    uses: ./.github/workflows/build-mysql.yml
./audit-fineract-20260816_101006/REPORT.md:1454:./.github/workflows/full-build-ci.yml:94:  run-integrations-tests-on-mariadb:
./audit-fineract-20260816_101006/REPORT.md:1455:./.github/workflows/full-build-ci.yml:96:    uses: ./.github/workflows/build-mariadb.yml
./audit-fineract-20260816_101006/REPORT.md:1456:./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:1457:./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./audit-fineract-20260816_101006/REPORT.md:1458:./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./audit-fineract-20260816_101006/REPORT.md:1459:./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./audit-fineract-20260816_101006/REPORT.md:1460:./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./audit-fineract-20260816_101006/REPORT.md:1461:./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./audit-fineract-20260816_101006/REPORT.md:1462:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1463:./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./audit-fineract-20260816_101006/REPORT.md:1464:./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./audit-fineract-20260816_101006/REPORT.md:1465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:1466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:1467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1468:./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./audit-fineract-20260816_101006/REPORT.md:1469:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:1470:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1471:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1472:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1473:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1474:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1475:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1476:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:1478:./README.md:130:MariaDB example:
./audit-fineract-20260816_101006/REPORT.md:1479:./README.md:133:# Assumes mariadb-java-client.jar exists in current dir.
./audit-fineract-20260816_101006/REPORT.md:1480:./README.md:134:# For MariaDB or MySQL, override default settings such as these:
./audit-fineract-20260816_101006/REPORT.md:1481:./README.md:135:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./audit-fineract-20260816_101006/REPORT.md:1482:./README.md:136:export FINERACT_DEFAULT_TENANTDB_PORT=3306
./audit-fineract-20260816_101006/REPORT.md:1483:./README.md:137:export FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://localhost:3306/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1484:./README.md:144:> Versions of mariadb driver and Fineract JARs are omitted from filenames above for brevity.
./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:1486:./README.md:198:**not** included due to license incompatibility (see LICENSE section below). To use Fineract with MySQL or MariaDB,
./audit-fineract-20260816_101006/REPORT.md:1487:./README.md:350:# start mariadb in background
./audit-fineract-20260816_101006/REPORT.md:1488:./README.md:351:docker run --name mariadb-12.2 -p 3306:3306 -e MARIADB_ROOT_PASSWORD=mysql -d mariadb:12.2.2 --innodb-snapshot-isolation=OFF

================================================================
## SEMANTIC ROOT USER SEARCH
================================================================
./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./.github/workflows/build-docker.yml:23:          - db_type: postgresql
./.github/workflows/build-docker.yml:24:            compose_file: docker-compose-postgresql.yml
./.github/workflows/build-e2e-tests.yml:28:      COMPOSE_FILE: docker-compose-postgresql-test-activemq.yml
./.github/workflows/build-postgresql.yml:1:name: Fineract Docker & Unit- & Integration tests - PostgreSQL
./.github/workflows/build-postgresql.yml:14:    name: PostgreSQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-postgresql.yml:29:      COMPOSE_FILE: docker-compose-postgresql-test.yml
./.github/workflows/build-postgresql.yml:30:      DOCKER_LOG_DIR: ci-logs/postgresql-shard-${{ matrix.shard_index }}
./.github/workflows/build-postgresql.yml:115:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-postgresql.yml:119:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-postgresql.yml:206:          name: test-results-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-postgresql.yml:232:          name: server-logs-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/full-build-ci.yml:82:  run-integrations-tests-on-postgresql:
./.github/workflows/full-build-ci.yml:84:    uses: ./.github/workflows/build-postgresql.yml
./.github/workflows/full-build-ci.yml:106:  run-liquibase-only-on-postgresql:
./.github/workflows/full-build-ci.yml:108:    uses: ./.github/workflows/liquibase-only-postgresql.yml
./.github/workflows/full-build-ci.yml:158:  run-integration-tests-sequentially-on-postgresql:
./.github/workflows/full-build-ci.yml:160:    uses: ./.github/workflows/run-integration-test-sequentially-postgresql.yml
./.github/workflows/liquibase-only-postgresql.yml:1:name: Fineract Liquibase Only mode - PostgreSQL
./.github/workflows/liquibase-only-postgresql.yml:18:      postgresql:
./.github/workflows/liquibase-only-postgresql.yml:19:        image: postgres:18.3
./.github/workflows/liquibase-only-postgresql.yml:23:          POSTGRES_USER: root
./.github/workflows/liquibase-only-postgresql.yml:24:          POSTGRES_PASSWORD: postgres
./.github/workflows/liquibase-only-postgresql.yml:25:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./.github/workflows/liquibase-only-postgresql.yml:69:      - name: Verify PostgreSQL connection
./.github/workflows/liquibase-only-postgresql.yml:71:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./.github/workflows/regression-safety-db-changes.yml:77:      postgresql:
./.github/workflows/regression-safety-db-changes.yml:78:        image: postgres:18.3
./.github/workflows/regression-safety-db-changes.yml:82:          POSTGRES_USER: root
./.github/workflows/regression-safety-db-changes.yml:83:          POSTGRES_PASSWORD: postgres
./.github/workflows/regression-safety-db-changes.yml:85:          --health-cmd="pg_isready -q -d postgres -U root"
./.github/workflows/regression-safety-db-changes.yml:92:      DB_PASSWORD: postgres
./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./.github/workflows/regression-safety-db-changes.yml:108:        --spring.datasource.hikari.username=root
./.github/workflows/regression-safety-db-changes.yml:109:        --spring.datasource.hikari.password=postgres
./.github/workflows/regression-safety-db-changes.yml:112:        --fineract.tenant.username=root
./.github/workflows/regression-safety-db-changes.yml:113:        --fineract.tenant.password=postgres
./.github/workflows/regression-safety-db-changes.yml:163:      - name: Wait for PostgreSQL
./.github/workflows/regression-safety-db-changes.yml:166:            echo "Waiting for postgres..."
./.github/workflows/regression-safety-db-changes.yml:238:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:249:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/regression-safety-db-changes.yml:263:          --spring.datasource.hikari.username=root \
./.github/workflows/regression-safety-db-changes.yml:264:          --spring.datasource.hikari.password=postgres \
./.github/workflows/regression-safety-db-changes.yml:267:          --fineract.tenant.username=root \
./.github/workflows/regression-safety-db-changes.yml:268:          --fineract.tenant.password=postgres" || {
./.github/workflows/regression-safety-db-changes.yml:333:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:343:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/run-integration-test-sequentially-postgresql.yml:1:name: Fineract Cargo & Unit- & Integration tests - Sequential Execution - PostgreSQL
./.github/workflows/run-integration-test-sequentially-postgresql.yml:26:      postgresql:
./.github/workflows/run-integration-test-sequentially-postgresql.yml:27:        image: postgres:18.3
./.github/workflows/run-integration-test-sequentially-postgresql.yml:31:          POSTGRES_USER: root
./.github/workflows/run-integration-test-sequentially-postgresql.yml:32:          POSTGRES_PASSWORD: postgres
./.github/workflows/run-integration-test-sequentially-postgresql.yml:33:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./.github/workflows/run-integration-test-sequentially-postgresql.yml:79:      - name: Verify PostgreSQL connection
./.github/workflows/run-integration-test-sequentially-postgresql.yml:81:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./.github/workflows/run-integration-test-sequentially-postgresql.yml:110:          ./gradlew --no-daemon --console=plain test -x :twofactor-tests:test -x :oauth2-test:test -x :fineract-e2e-tests-runner:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/run-integration-test-sequentially-postgresql.yml:111:          ./gradlew --no-daemon --console=plain :twofactor-tests:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/run-integration-test-sequentially-postgresql.yml:112:          ./gradlew --no-daemon --console=plain :oauth2-tests:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/smoke-messaging.yml:22:            compose_file: docker-compose-postgresql-activemq.yml
./.github/workflows/smoke-messaging.yml:24:            compose_file: docker-compose-postgresql-kafka.yml
./.github/workflows/verify-liquibase-backward-compatibility.yml:19:      postgresql:
./.github/workflows/verify-liquibase-backward-compatibility.yml:20:        image: postgres:18.3
./.github/workflows/verify-liquibase-backward-compatibility.yml:24:          POSTGRES_USER: root
./.github/workflows/verify-liquibase-backward-compatibility.yml:25:          POSTGRES_PASSWORD: postgres
./.github/workflows/verify-liquibase-backward-compatibility.yml:27:          --health-cmd="pg_isready -q -d postgres -U root"
./.github/workflows/verify-liquibase-backward-compatibility.yml:34:      DB_PASSWORD: postgres
./.github/workflows/verify-liquibase-backward-compatibility.yml:80:      - name: Wait for PostgreSQL
./.github/workflows/verify-liquibase-backward-compatibility.yml:83:            echo "Waiting for postgres..."
./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:120:          --spring.datasource.hikari.username=root \
./.github/workflows/verify-liquibase-backward-compatibility.yml:121:          --spring.datasource.hikari.password=postgres \
./.github/workflows/verify-liquibase-backward-compatibility.yml:124:          --fineract.tenant.username=root \
./.github/workflows/verify-liquibase-backward-compatibility.yml:125:          --fineract.tenant.password=postgres" &
./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:169:          --spring.datasource.hikari.username=root \
./.github/workflows/verify-liquibase-backward-compatibility.yml:170:          --spring.datasource.hikari.password=postgres \
./.github/workflows/verify-liquibase-backward-compatibility.yml:173:          --fineract.tenant.username=root \
./.github/workflows/verify-liquibase-backward-compatibility.yml:174:          --fineract.tenant.password=postgres" &
./CONTRIBUTING.md:125:  -x :oauth2-tests:test :fineract-e2e-tests-runner:test -PdbType=postgresql
./CONTRIBUTING.md:127:in `.github/workflows/build-postgresql.yml` often take an hour or longer to complete.
./README.md:4:[![Build](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml/badge.svg?branch=develop)](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml)
./README.md:61:- PostgreSQL running locally, listening on port 5432 with proper permissions (see [below](#database-and-tables) for how to run PostgreSQL in Docker)
./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./README.md:314:JMS based messaging is disabled by default. In `docker-compose-postgresql-activemq.yml` an example is shown, where ActiveMQ is enabled. In that configuration one Spring Batch Manager instance and two Spring Batch Worker instances are created.
./README.md:327:Kafka support is also disabled by default. In `docker-compose-postgresql-kafka.yml` an example is shown, where self-hosted Kafka is enabled for both External Events and Spring Batch Remote Job execution.
./README.md:330:An example MSK setup can be found in `docker-compose-postgresql-kafka-msk.yml`.
./README.md:341:# start postgresql in background
./README.md:342:docker run --name postgres -p 5432:5432 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=postgres -u nobody:nogroup -d postgres:18.3
./README.md:344:docker rm -f postgres
./README.md:347:Similarly, for one of the [deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL) database backends:
./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./README.md:375:* ... then PostgreSQL saves the LocalDateTime as is: 2022-08-11 17:15
./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./SECURITY.md:77:                                                          [Database (PostgreSQL)]
./SECURITY.md:95:- **Database**: PostgreSQL recommended.
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:214:        dependency 'org.liquibase.ext:liquibase-postgresql:4.33.0'
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./config/docker/compose/postgresql.yml:22:  postgresql:
./config/docker/compose/postgresql.yml:23:    image: postgres:18.3
./config/docker/compose/postgresql.yml:25:      - ${PWD}/config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:/docker-entrypoint-initdb.d/01-init.sh:Z,ro
./config/docker/compose/postgresql.yml:28:      - ${PWD}/config/docker/env/postgresql.env
./config/docker/compose/postgresql.yml:30:      test: [ "CMD", "pg_isready", "-q", "-d", "postgres", "-U", "root" ]
./config/docker/env/fineract-common.env:30:FINERACT_HIKARI_USERNAME=root
./config/docker/env/fineract-mariadb.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./config/docker/env/fineract-mysql.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./config/docker/env/postgresql.env:20:POSTGRES_USER=root
./config/docker/env/postgresql.env:21:POSTGRES_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/env/postgresql.env:22:FINERACT_DB_USER=postgres
./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:22:export PGPASSWORD=$POSTGRES_PASSWORD;
./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:23:psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./docker-compose-custom.yml:23:      file: ./config/docker/compose/postgresql.yml
./docker-compose-custom.yml:24:      service: postgresql
./docker-compose-custom.yml:39:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-development.yml:60:      file: ./config/docker/compose/postgresql.yml
./docker-compose-development.yml:61:      service: postgresql
./docker-compose-development.yml:83:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-activemq.yml:30:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-activemq.yml:31:      service: postgresql
./docker-compose-postgresql-activemq.yml:45:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-activemq.yml:63:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka-msk.yml:25:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-kafka-msk.yml:26:      service: postgresql
./docker-compose-postgresql-kafka-msk.yml:40:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka-msk.yml:59:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka.yml:31:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-kafka.yml:32:      service: postgresql
./docker-compose-postgresql-kafka.yml:48:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka.yml:66:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-test-activemq.yml:30:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-test-activemq.yml:31:      service: postgresql
./docker-compose-postgresql-test-activemq.yml:45:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-test.yml:22:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-test.yml:23:      service: postgresql
./docker-compose-postgresql-test.yml:67:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql.yml:26:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql.yml:27:      service: postgresql
./docker-compose-postgresql.yml:41:      - ./config/docker/env/fineract-postgresql.env
./fineract-cob/src/main/java/org/apache/fineract/cob/domain/AbstractLockingService.java:68:        // Uses DatabaseSpecificSQLGenerator.in() to emit ANY(?) on PostgreSQL instead of IN($1,...$N),
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:102:    void findLockIdsByLoanIdInOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:103:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:118:    void findLockIdsByLoanIdInAndLockOwnerOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:119:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-command-jdbc/dependencies.gradle:34:            'org.postgresql:postgresql',
./fineract-command-jdbc/dependencies.gradle:60:            'org.testcontainers:postgresql',
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml:25:    <changeSet author="fineract" id="command-00001" context="postgresql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:34:    <changeSet author="fineract" id="command-00003" context="postgresql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./fineract-command-test/dependencies.gradle:37:            'org.postgresql:postgresql',
./fineract-command-test/dependencies.gradle:55:            'org.testcontainers:postgresql',
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:31:import org.testcontainers.containers.PostgreSQLContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:43:    protected static final PostgreSQLContainer<?> POSTGRES_CONTAINER = new PostgreSQLContainer<>(DockerImageName.parse("postgres:18.3"))
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:57:        postgres(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:67:    protected static void postgres(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:68:        POSTGRES_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:70:        registry.add("spring.datasource.driver-class-name", POSTGRES_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:71:        registry.add("spring.datasource.username", POSTGRES_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:72:        registry.add("spring.datasource.password", POSTGRES_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:73:        registry.add("spring.datasource.url", POSTGRES_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:74:        registry.add("spring.datasource.platform", () -> "postgresql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:75:        registry.add("spring.liquibase.contexts", () -> "postgresql");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:128:        if ("org.postgresql.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:129:            return "jdbc:postgresql";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/persistence/DatabaseSelectingPersistenceUnitPostProcessor.java:32:            DatabaseType.POSTGRESQL, TargetDatabase.PostgreSQL);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:57:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:70:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:85:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:117:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:127:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:137:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:147:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:157:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:167:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:178:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:188:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:198:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:268:        if (dialect.isPostgres()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:282:            case POSTGRESQL -> (Long) keyHolder.getKeys().get("id");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:297:            case POSTGRESQL -> " " + dateColumn + "+1";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:306:     * For PostgreSQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:309:     * <li>This avoids the PostgreSQL limit of 65,535 bind parameters, since all IDs are passed as one array
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:326:            case POSTGRESQL -> column + " = ANY (?)";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:337:     * For PostgreSQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:352:     *             if PostgreSQL array creation fails due to a {@link java.sql.SQLException}
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:356:            case POSTGRESQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:24:    POSTGRESQL, //
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:31:    public boolean isPostgres() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:32:        return this == POSTGRESQL;
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:33:            DatabaseType.POSTGRESQL);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:60:    public boolean isPostgreSQL() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:61:        return DatabaseType.POSTGRESQL == currentDatabaseType.get();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:80:    // precision for TIME, TIMESTAMP (postgres) and INTERVAL specifies the number of fractional digits retained in the
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:108:    // /* *** POSTGRES *** */
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:30:public class PostgreSQLQueryService implements DatabaseQueryService {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:35:    public PostgreSQLQueryService(DatabaseTypeResolver databaseTypeResolver) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:41:        return databaseTypeResolver.isPostgreSQL();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImpl.java:38:    // Uses DatabaseSpecificSQLGenerator.in() to emit ANY(?) on PostgreSQL instead of IN($1,...$N),
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGeneratorTest.java:72:    public void testInParametersForOnPostgresReleasesConnectionAfterArrayCreation() throws SQLException {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGeneratorTest.java:73:        Mockito.when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:85:    void markEventsSentOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:86:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/security/utils/EncryptionUtilTest.java:32:        String data = "postgres";
./fineract-core/src/test/java/org/apache/fineract/infrastructure/security/utils/EncryptionUtilTest.java:50:        assertThat(result).isEqualTo("postgres");
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:7:Fineract officially supports PostgreSQL.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:24:|`org.postgresql.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:25:|PostgreSQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:73:After 1.6.x, PostgreSQL support was added to the platform hence there was a need to make the data-access layer and the schema migration as database independent as possible. Because of that, from Fineract 1.7.0, Flyway is not used anymore but Liquibase is.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:80:* `postgresql` - only set when the database is a PostgreSQL database
./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./fineract-doc/src/docs/en/chapters/architecture/technology.adoc:12:* PostgreSQL
./fineract-doc/src/docs/en/chapters/development/index.adoc:4:* PostgreSQL >= 18.0 (https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[support for other backend databases is deprecated])
./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:93:# assumes reachable, healthy postgresql with default username, password, and port
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:107:# assumes reachable, healthy postgresql with default username, password, and port
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:17:ContainerDb_Ext(pgDb, "Database", "PostgreSQL")
./fineract-e2e-tests-core/build.gradle:105:    testImplementation 'org.postgresql:postgresql'
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:50:fineract-test.db.protocol=${TESTDB_PROTOCOL:jdbc:postgresql}
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:54:fineract-test.db.username=${TESTDB_USERNAME:postgres}
./fineract-e2e-tests-runner/build.gradle:75:    testImplementation 'org.postgresql:postgresql'
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:27:  <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:93:  <changeSet author="fineract" id="3" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:174:  <changeSet author="fineract" id="5" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:27:  <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:36:  <changeSet author="fineract" id="2" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml:27:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:45:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:109:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml:30:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:38:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:49:    <changeSet author="fineract" id="3" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:60:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0017_add_external_asset_owner_loan_product_attr_index.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0018_add_external_asset_owner_transfer_outstanding_interest_strategy.xml:27:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:231:    <!-- Create m_loan_originator table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:232:    <changeSet id="loan-origination-011" author="fineract" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:341:    <!-- Create m_loan_originator_mapping table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:342:    <changeSet id="loan-origination-015" author="fineract" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0004_add_global_config_originator_creation.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:58:    <!-- Create m_wc_loan_originator_mapping table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:59:    <changeSet id="wc-loan-origination-002" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:31:    <changeSet author="fineract" id="1001-1" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:61:    <changeSet id="1001-4" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml:91:    <changeSet author="fineract" id="1002-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml:70:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml:58:    <changeSet id="3" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml:85:    <changeSet author="fineract" id="1016-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml:57:    <changeSet author="fineract" id="1021-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml:31:    <changeSet author="fineract" id="1029-3-postgresql" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml:55:    <changeSet id="2-postgresql" author="fineract" context="postgresql">
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml:64:    -4-pg" context="postgresql">
./fineract-provider/build.gradle:126:    // Spins up a real PostgreSQL for self-contained persistence tests (e.g. JpaJdbcSameTransactionVisibilityTest) that
./fineract-provider/build.gradle:128:    testImplementation 'org.testcontainers:postgresql:1.20.4'
./fineract-provider/build.gradle:187:project.ext.pgPassword='postgres'
./fineract-provider/build.gradle:198:    driver 'org.postgresql:postgresql'
./fineract-provider/build.gradle:210:            it.moduleVersion.id.group != 'org.postgresql'
./fineract-provider/build.gradle:239:    description = "Creates the PostgreSQL Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:241:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:247:    description = "Drops the specified PostgreSQL database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:249:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:351:        implementation 'org.postgresql:postgresql'
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:31:            "postgresql");
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/TenantDatabaseStateVerifier.java:48:        return !dbQueryService.isTablePresent(dataSource, databaseTypeResolver.isPostgreSQL() ? tableName.toLowerCase() : tableName);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtil.java:273:     * Supported grammar: a single column name, optionally double-quoted (Postgres/ANSI) or backtick-quoted
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:237:                } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/ScheduledJobRunnerConfig.java:61:        // causes serialization failures/contention (notably on PostgreSQL). Protection against duplicate job launches
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:23:import static org.springframework.batch.support.DatabaseType.POSTGRES;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:33:import org.springframework.jdbc.support.incrementer.PostgresSequenceMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:64:        } else if (databaseType == POSTGRES) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:65:            return new PostgresSequenceMaxValueIncrementer(dataSource, incrementerName);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/domain/JobExecutionRepository.java:160:            if (databaseTypeResolver.isPostgreSQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/SchedularWritePlatformServiceJpaRepositoryImpl.java:140:    // serialization failure (e.g. Postgres 40001 under the pool's REPEATABLE_READ default) recover:
./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:402:        } else if (realCause.getMessage().contains("'unq_short_name'") || containsDuplicateShortnameErrorForPostgreSQL(realCause)
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:418:    private static boolean containsDuplicateShortnameErrorForPostgreSQL(Throwable realCause) {
./fineract-provider/src/main/resources/application.properties:57:fineract.tenant.username=${FINERACT_DEFAULT_TENANTDB_UID:root}
./fineract-provider/src/main/resources/application.properties:58:fineract.tenant.password=${FINERACT_DEFAULT_TENANTDB_PWD:postgres}
./fineract-provider/src/main/resources/application.properties:471:spring.datasource.hikari.driverClassName=${FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME:org.postgresql.Driver}
./fineract-provider/src/main/resources/application.properties:472:spring.datasource.hikari.jdbcUrl=${FINERACT_HIKARI_JDBC_URL:jdbc:postgresql://localhost:5432/fineract_tenants}
./fineract-provider/src/main/resources/application.properties:473:spring.datasource.hikari.username=${FINERACT_HIKARI_USERNAME:root}
./fineract-provider/src/main/resources/application.properties:474:spring.datasource.hikari.password=${FINERACT_HIKARI_PASSWORD:postgres}
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:26:    <property name="current_date" value="CURRENT_DATE" context="postgresql"/>
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:29:    <property name="uuid" value="uuid_generate_v4()" context="postgresql"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/changelog-tenant-store.xml:25:     <include file="parts/0003_reset_postgresql_sequences.xml" relativeToChangelogFile="true"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0003_reset_postgresql_sequences.xml:25:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml:29:        <sql dbms="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/changelog-tenant.xml:25:    <include file="parts/0003_postgresql_specific_initial_data.xml" relativeToChangelogFile="true"/>
./fineract-provider/src/main/resources/db/changelog/tenant/changelog-tenant.xml:248:    <include file="parts/0227_postgresql_client_and_loan_trends_reports.xml" relativeToChangelogFile="true" />
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:25:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:477:    <changeSet author="fineract" id="2-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1392:    <changeSet author="fineract" id="3-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1434:    <changeSet author="fineract" id="883-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1440:    <changeSet author="fineract" id="884-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:31:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:37:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:43:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:49:    <changeSet author="fineract" id="5" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:136:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml:37:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:34:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:97:    <changeSet author="fineract" id="8" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:129:    <changeSet id="12" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml:23:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:35:    <changeSet id="client-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:54:    <changeSet id="loan-7" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:73:    <changeSet id="loan-transaction-13" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:91:    <changeSet author="fineract" id="client-transaction-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:131:    <changeSet id="client-transaction-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:150:    <changeSet author="fineract" id="floating-rate-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:179:    <changeSet id="floating-rate-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:199:    <changeSet author="fineract" id="floating-rate-period-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:228:    <changeSet id="floating-rate-period-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:32:    <changeSet author="fineract" id="journal-entry-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:64:    <changeSet id="journal-entry-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0029_add_delinquency_buckets.xml:135:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:31:    <changeSet author="fineract" id="business_date-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:63:    <changeSet id="business_date-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:31:    <changeSet author="fineract" id="client_identifier-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:63:    <changeSet id="client_identifier-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:31:    <changeSet author="fineract" id="loan_repayment_schedule-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:63:    <changeSet id="loan_repayment_schedule-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:83:    <changeSet author="fineract" id="loan_repayment_schedule_history-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:96:    <changeSet id="loan_repayment_schedule_history-2" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:31:    <changeSet author="fineract" id="note-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:63:    <changeSet id="note-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:31:    <changeSet author="fineract" id="calendar-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:63:    <changeSet id="calendar-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:31:    <changeSet author="fineract" id="portfolio_command_source-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:46:    <changeSet id="portfolio_command_source-3" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0045_external_event_table_data_binary.xml:36:    <changeSet author="fineract" id="2-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0048_rework_loan_account_locks.xml:41:    <changeSet author="fineract" id="10" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0052_loan_transaction_chargeback.xml:56:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0053_add_external_events_purge_job.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:48:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0067_add_configurations_for_repayment_due_business_steps.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:28:   <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0073_add_result_status_code_to_command_source.xml:26:    <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0075_add_processed_commands_purge_job.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0078_add_configuration_cob_bulk_event.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0081_add_configuration_event_producer_batch_size.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:113:    <changeSet author="fineract" id="29" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:125:    <changeSet author="fineract" id="10" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:137:    <changeSet author="fineract" id="11" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:149:    <changeSet author="fineract" id="12" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:162:    <changeSet author="fineract" id="13" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:176:    <changeSet author="fineract" id="14" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0096_modify_created_and_sent_at_date_external_events.xml:30:    <changeSet author="fineract" id="2-postgres" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0103_modify_parameter_json_column_custom_job_parameters.xml:30:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0107_add_configuration_charges_accrual_date.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:49:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:68:            org/springframework/batch/core/migration/5.0/migration-postgresql.sql
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:36:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:47:    <changeSet author="fineract" id="3" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0116_add_configuration_asset_externalization_of_non_active_loans.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:74:    <changeSet id="2" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:111:    <changeSet id="3" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:129:    <changeSet id="4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:147:    <changeSet id="5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:165:    <changeSet id="6" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:183:    <changeSet id="7" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:201:    <changeSet id="8" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0132_add_configuration_loan_next_repayment_date_calculation.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0136_loan_reaging_parameters.xml:57:    <changeSet id="2-postgresql" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0146_add_final_constraints.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0147_enable_payment_hub_integration.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:39:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:75:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0155_add_configuration_enable_immediate_charge_accrual_post_maturity.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0157_create_index_m_loan_transaction_relation.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0157_create_index_m_loan_transaction_relation.xml:37:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:25:    <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:104:    <changeSet author="fineract" id="5" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0162_add_additional_audit_fields_to_term_variations.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0167_create_m_calendar_instance_index.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:105:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0177_acc_journal_entry_index.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:105:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0192_create_loan_approved_amount_history.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:107:    <changeSet id="4" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:127:    <changeSet id="6" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:147:    <changeSet id="8" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:25:    <changeSet id="1" author="fineract"  context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:74:    <changeSet id="2" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:84:    <changeSet id="3" author="fineract"  context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:206:    <changeSet id="4" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:216:    <changeSet id="5" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:246:    <changeSet id="11" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:266:    <changeSet id="13" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:286:    <changeSet id="15" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:306:    <changeSet id="17" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:326:    <changeSet id="19" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0204_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_buybacks.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0206_transaction_summary_with_asset_owner_classification_name_bug_fix.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0209_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_asset_sales.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0213_transaction_summary_adding_originators.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0214_trial_balance_summary_adding_originators.xml:232:    <changeSet author="fineract" id="1771416510620-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0215_transaction_summary_reports_add_buydown_fee_types.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0219_remove_self_service_feature.xml:45:    <changeSet author="fineract" id="984" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0220_add_login_retry_configuration.xml:24:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0221_transaction_summary_reports_fix_after_originator_details.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0222_transaction_summary_reports_fix_after_originator_details.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0223_trial_balance_summary_rename_originators_column.xml:232:    <changeSet author="fineract" id="1771416510620-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0224_add_allow_cash_and_non_cash_accrual_config.xml:24:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0226_trial_balance_summary_fix_originator_join_conditions.xml:237:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:26:    <changeSet author="fineract" id="postgresql-client-trends-by-week" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:37:    <changeSet author="fineract" id="postgresql-client-trends-by-month" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:49:    <changeSet author="fineract" id="postgresql-loan-trends-by-week" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:62:    <changeSet author="fineract" id="postgresql-loan-trends-by-month" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0229_trial_balance_summary_fix_empty_space.xml:237:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0230_add_forgot_password.xml:33:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0233_backfill_repayment_start_date_type_on_loan.xml:64:    <changeSet author="fineract" id="0233-step-2-backfill-repayment-start-date-type" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0235_transaction_summary_reports_buydown_fee_allocation.xml:25:    <changeSet author="fineract" id="0235-buydown-fee-allocation-asset-owner" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0236_transaction_summary_reports_fix_for_cap_income_amortization_duplicates.xml:25:    <changeSet author="fineract" id="0236-fix-cap-income-amortization-duplicates" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0237_trial_balance_summary_report_update_originator_inline_join.xml:236:    <changeSet author="fineract" id="0237-2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0238_transaction_summary_report_update_originator_inline_join.xml:25:    <changeSet author="fineract" id="0238-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_update_m_tellers_unique_key.xml:32:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/test/java/org/apache/fineract/TestConfiguration.java:129:        given(mock.databaseType()).willReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/java/org/apache/fineract/TestConfiguration.java:130:        given(mock.isPostgreSQL()).willReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:84:    void testRetrieveAllSentWithPostgres() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:88:        // Simulate Postgres environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:90:        when(databaseTypeResolver.isPostgreSQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:100:        // Verify Postgres specific syntax (LIMIT 5)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:101:        assertTrue(executedSql.contains("LIMIT 5 OFFSET 0"), "SQL should contain Postgres LIMIT clause: " + executedSql);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:68:    public static final String MASTER_DB_JDBC_URL = "jdbc:postgresql://" + MASTER_DB_SERVER + ":" + MASTER_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:77:    public static final String READONLY_DB_JDBC_URL = "jdbc:postgresql://" + READONLY_DB_SERVER + ":" + READONLY_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:86:    public static final String MASTER_DB_DRIVER_CLASS_NAME = "org.postgresql.Driver";
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:133:        given(databaseMetaData.getURL()).willReturn("jdbc:postgresql://localhost:5432/fineract_tenants");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:45:import org.testcontainers.containers.PostgreSQLContainer;
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:52: * flushed-but-not-yet-committed writes. It runs against a real PostgreSQL (via Testcontainers) with a real EclipseLink
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:68: * <li>comparing {@code pg_backend_pid()} (unique per PostgreSQL backend/connection) obtained via the EntityManager vs
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:82:    private static final PostgreSQLContainer<?> POSTGRES = new PostgreSQLContainer<>("postgres:16-alpine");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:104:        // physical PostgreSQL backend: JpaTransactionManager exposes EclipseLink's connection to plain JDBC even
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:108:                JdbcTemplate must run on the same physical PostgreSQL backend as EclipseLink,
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:223:        dataSource.setDriverClassName("org.postgresql.Driver");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:224:        dataSource.setJdbcUrl(POSTGRES.getJdbcUrl());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:225:        dataSource.setUsername(POSTGRES.getUsername());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:226:        dataSource.setPassword(POSTGRES.getPassword());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:236:        // drop-and-create keeps each test run isolated even though they share the same PostgreSQL database.
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:239:        properties.put("eclipselink.target-database", "org.eclipse.persistence.platform.database.PostgreSQLPlatform");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:104:        when(databaseTypeResolver.isPostgreSQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:105:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:142:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/resources/application-test.properties:38:fineract.tenant.username=root
./fineract-provider/src/test/resources/application-test.properties:301:spring.datasource.hikari.username=root
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:67:      | ["pg_client_encoding()=pg_client_encoding()" ,"POSTGRESQL"]              | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:68:      | ["get_current_ts_config()=get_current_ts_config()" ,"POSTGRESQL"]        | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:69:      | ["quote_literal(42.5)=quote_literal(42.5)" ,"POSTGRESQL"]                | 39    | SQL validation error: invalid SQL statement (detected 'inject-timing' pattern)        |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:70:      | ["current_database()=current_database()" ,"POSTGRESQL"]                  | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-report/src/main/java/org/apache/fineract/infrastructure/report/service/ReportParameterTypeResolverImpl.java:48:        return databaseTypeResolver.isPostgreSQL() ? "\"" + columnName + "\"" : columnName;
./fineract-security/dependencies.gradle:28:    // PostgreSQL driver for SQL injection prevention utilities
./fineract-security/dependencies.gradle:29:    implementation 'org.postgresql:postgresql'
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:26:import org.postgresql.core.Utils;
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:46:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:140:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:141:            // PostgreSQL uses double quotes for identifier quoting
./fineract-war/setenv.sh:25:export FINERACT_HIKARI_USERNAME="root"
./fineract-war/setenv.sh:49:export FINERACT_DEFAULT_TENANTDB_UID="root"
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:154:    <!-- Add UTC datetime columns for audit fields (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:155:    <changeSet author="fineract" id="wclp-0001-4-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:61:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:62:    <changeSet author="fineract" id="wcl-0002-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:128:    <!-- Add UTC datetime columns for m_wc_loan_balance (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:129:    <changeSet author="fineract" id="wcl-0005-1-balance-utc-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:202:    <!-- Add UTC datetime columns for audit on payment allocation rule (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:203:    <changeSet author="fineract" id="wcl-0005-3-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:262:    <!-- Add UTC datetime columns for m_wc_loan_note (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:263:    <changeSet author="fineract" id="wcl-0005-5-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0008_delinquency_for_working_capital_loans.xml:88:    <changeSet author="fineract" id="create-m-delinquency-payment-rule-table-4" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0009_wc_loan_amortization_model.xml:73:    <changeSet author="fineract" id="wcl-0008-4-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:87:    <changeSet author="fineract" id="wcl-0008-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:223:    <changeSet author="fineract" id="wcl-0008-11-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:95:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:96:    <changeSet author="fineract" id="wcl-0014-3-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:70:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:71:    <changeSet author="fineract" id="wcl-0015-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:98:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:99:    <changeSet author="fineract" id="1774944419953-1" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:81:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:82:    <changeSet author="fineract" id="wcl-0025-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:80:    <changeSet id="wclp-0028-3-add-wc-delinquency-utc-columns-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:115:    <changeSet id="wclp-0028-3-2-sync-wc-delinquency-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:173:    <changeSet id="wclp-0028-4-2-sync-wc-breach-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0029_drop_legacy_wc_configuration_tables.xml:46:    <changeSet id="wclp-0029-0-1-sync-wc-delinquency-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0029_drop_legacy_wc_configuration_tables.xml:105:    <changeSet id="wclp-0029-3-2-sync-wc-breach-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0034_wc_loan_discount_transaction.xml:73:    <changeSet id="1776424461773-1" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0036_wc_loan_period_payment_rate_change.xml:75:    <changeSet author="fineract" id="wcl-0036-2-audit-columns-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0042_wc_loan_charge.xml:100:    <changeSet author="fineract" id="1779376044624-1" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:74:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:75:    <changeSet author="fineract" id="wcl-0045-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0047_wc_loan_near_breach_action.xml:65:    <changeSet author="fineract" id="wcl-0045-2-audit-columns-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0049_wc_loan_breach_reset.xml:71:    <changeSet author="fineract" id="wcl-0049-4-pg" context="postgresql">
./integration-tests/build.gradle:70:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./integration-tests/build.gradle:71:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./integration-tests/build.gradle:73:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/build.gradle:78:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/src/test/java/org/apache/fineract/integrationtests/MakercheckerTest.java:250:            // verify without maker checker, so transaction rollback in postgres doesn't break the test
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:385:     * UC6: Test database-specific escaping through API for PostgreSQL
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:388:    void uc6_testPostgreSQLEscapingThroughAPI() {
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:389:        log.info("Testing PostgreSQL escaping behavior through API");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:391:        // Test PostgreSQL-specific SQL injection patterns
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:404:            // If successful, the PostgreSQL special syntax was safely escaped
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:406:            log.info("PostgreSQL special characters and syntax safely escaped");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:410:                    "Should not get SQL syntax error for PostgreSQL escaping test. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:414:                    "Should not get PostgreSQL position error. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:416:            log.info("PostgreSQL escaping prevented SQL injection with validation error");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/ClientAndLoanTrendsPostgresTest.java:30:public class ClientAndLoanTrendsPostgresTest extends IntegrationTest {
./kubernetes/kubectl-startup.sh:24:kubectl create secret generic fineract-tenants-db-secret --from-literal=username=root --from-literal=password=$(head /dev/urandom | LC_CTYPE=C tr -dc A-Za-z0-9 | head -c 16) 2>/dev/null || echo "Secret already exists, skipping..."
./oauth2-tests/build.gradle:66:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./oauth2-tests/build.gradle:67:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./oauth2-tests/build.gradle:69:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./oauth2-tests/build.gradle:74:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./renovate.json:39:    "matchPackageNames": ["org.liquibase:liquibase-core", "org.liquibase.ext:liquibase-postgresql"],
./twofactor-tests/build.gradle:63:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./twofactor-tests/build.gradle:64:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./twofactor-tests/build.gradle:66:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./twofactor-tests/build.gradle:71:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./docker-compose.yml.mariadb-backup:32:      - FINERACT_DEFAULT_TENANTDB_UID=root
./docker-compose.yml:3:    image: postgres:17
./docker-compose.yml:6:      POSTGRES_USER: postgres
./docker-compose.yml:7:      POSTGRES_PASSWORD: postgres
./docker-compose.yml:8:      POSTGRES_DB: fineract_tenants
./docker-compose.yml:10:      - fineract_postgres_data:/var/lib/postgresql/data
./docker-compose.yml:14:      test: ["CMD-SHELL", "pg_isready -U postgres -d fineract_tenants"]
./docker-compose.yml:30:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./docker-compose.yml:31:      FINERACT_DEFAULT_TENANTDB_PWD: postgres
./docker-compose.yml:34:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./docker-compose.yml:35:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./docker-compose.yml:38:  fineract_postgres_data:
./fineract-audit.sh:236:run docker volume inspect fineract_fineract_postgres_data
./fineract-audit.sh:296:section "POSTGRES VERSION"
./fineract-audit.sh:299:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:305:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:311:    psql -U postgres -d postgres \
./fineract-audit.sh:317:    psql -U postgres -d postgres \
./fineract-audit.sh:323:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:329:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:339:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:350:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:361:section "POSTGRES CONNECTIONS"
./fineract-audit.sh:364:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./fineract-audit.sh:396:section "POSTGRES LOGS - LAST 500 LINES"
./fineract-audit.sh:400:section "POSTGRES AUTHENTICATION ERRORS"
./fineract-audit.sh:404:    'authentication|password|failed|FATAL|connection|root|postgres' \
./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./fineract-audit.sh:448:    'username.?[:=].?root|UID.?[:=].?root|USERNAME.?[:=].?root|root@|user.?root|postgres' \
./fineract-audit.sh:462:section "POSTGRES CONFIGURATION"
./fineract-audit.sh:468:    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
./fineract-audit.sh:553:docker image inspect postgres:17 \
./fineract-audit.sh:610:if docker exec "$DB_CONTAINER" pg_isready -U postgres -d fineract_tenants >/dev/null 2>&1; then
./fineract-audit.sh:611:    echo "OK: PostgreSQL accepting connections"
./fineract-audit.sh:613:    echo "CRITICAL: PostgreSQL not accepting connections"
./fineract-audit.sh:626:echo "[A4] Checking PostgreSQL driver configuration..."
./fineract-audit.sh:698:L4 = PostgreSQL availability
./fineract-audit.sh:699:L5 = PostgreSQL authentication
./fineract-audit.sh:717:If Docker networking and PostgreSQL are healthy but Fineract
./audit-fineract-20260816_101006/REPORT.md:90:psql (PostgreSQL) 17.10 (Debian 17.10-0+deb13u1)
./audit-fineract-20260816_101006/REPORT.md:124:    image: postgres:17
./audit-fineract-20260816_101006/REPORT.md:127:      POSTGRES_USER: postgres
./audit-fineract-20260816_101006/REPORT.md:128:      POSTGRES_PASSWORD: ***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:129:      POSTGRES_DB: fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:131:      - fineract_postgres_data:/var/lib/postgresql/data
./audit-fineract-20260816_101006/REPORT.md:135:      test: ["CMD-SHELL", "pg_isready -U postgres -d fineract_tenants"]
./audit-fineract-20260816_101006/REPORT.md:151:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:155:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:156:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:159:  fineract_postgres_data:
./audit-fineract-20260816_101006/REPORT.md:172:./docker-compose-postgresql-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:173:./docker-compose-postgresql-kafka-msk.yml
./audit-fineract-20260816_101006/REPORT.md:174:./docker-compose-postgresql-kafka.yml
./audit-fineract-20260816_101006/REPORT.md:175:./docker-compose-postgresql-test-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:176:./docker-compose-postgresql-test.yml
./audit-fineract-20260816_101006/REPORT.md:177:./docker-compose-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:189:6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf   postgres:17                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              5 hours ago    Up 5 hours (healthy)           0.0.0.0:5433->5432/tcp, :::5433->5432/tcp                                                        fineract-db
./audit-fineract-20260816_101006/REPORT.md:195:695b44f7b72b4aace8dbfd4fefdccf5da6ae8ca07f70e3223f234c5a8158cfe0   postgres:15                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              41 hours ago   Up 41 hours (healthy)          5432/tcp                                                                                         btcpayserver-postgres-1
./audit-fineract-20260816_101006/REPORT.md:196:1a6d1891beeebf7ee6b753521d340633a7eab6c72fa230656d149078013b9809   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Created                                                                                                                         oracle-forge-postgres-1
./audit-fineract-20260816_101006/REPORT.md:202:42b88eabca6e88cdbadc8b6242a71f8c49b037210a62b28119faa936aba0b4cc   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Up 2 days                      0.0.0.0:5432->5432/tcp, :::5432->5432/tcp                                                        testsystemoracleflash-postgres-1
./audit-fineract-20260816_101006/REPORT.md:214:79c325f47dade3de2d352c269ff3b5cd9ea9cb5305b62686f069aa91b6df16b5   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              3 days ago     Exited (0) 3 days ago                                                                                                           fin_kong_db
./audit-fineract-20260816_101006/REPORT.md:250:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:251:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:252:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:265:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:266:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:267:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:323:Image=postgres:17
./audit-fineract-20260816_101006/REPORT.md:337:PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/lib/postgresql/17/bin
./audit-fineract-20260816_101006/REPORT.md:338:PGDATA=/var/lib/postgresql/data
./audit-fineract-20260816_101006/REPORT.md:341:POSTGRES_DB=fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:342:POSTGRES_PASSWORD=***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:343:POSTGRES_USER=postgres
./audit-fineract-20260816_101006/REPORT.md:460:local     btcpayserver_postgres_data
./audit-fineract-20260816_101006/REPORT.md:482:local     fineract_fineract_postgres_data
./audit-fineract-20260816_101006/REPORT.md:498:$ docker volume inspect fineract_fineract_postgres_data
./audit-fineract-20260816_101006/REPORT.md:506:            "com.docker.compose.volume": "fineract_postgres_data"
./audit-fineract-20260816_101006/REPORT.md:508:        "Mountpoint": "/var/lib/docker/volumes/fineract_fineract_postgres_data/_data",
./audit-fineract-20260816_101006/REPORT.md:509:        "Name": "fineract_fineract_postgres_data",
./audit-fineract-20260816_101006/REPORT.md:689:{"Status":"healthy","FailingStreak":0,"Log":[{"Start":"2026-08-16T10:09:44.466083444+02:00","End":"2026-08-16T10:09:44.550958504+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:49.55206051+02:00","End":"2026-08-16T10:09:49.636611436+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:54.637453767+02:00","End":"2026-08-16T10:09:54.729532249+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:59.730541145+02:00","End":"2026-08-16T10:09:59.837329003+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:10:04.83780125+02:00","End":"2026-08-16T10:10:04.928101532+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"}]}
./audit-fineract-20260816_101006/REPORT.md:692:## POSTGRES VERSION
./audit-fineract-20260816_101006/REPORT.md:695:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT version();
./audit-fineract-20260816_101006/REPORT.md:698: PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:706:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT current_database(), current_user, inet_server_addr(), inet_server_port();
./audit-fineract-20260816_101006/REPORT.md:709: fineract_tenants | postgres     |                  |                 
./audit-fineract-20260816_101006/REPORT.md:717:$ docker exec fineract-db psql -U postgres -d postgres -c \l
./audit-fineract-20260816_101006/REPORT.md:721: fineract_tenants | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
./audit-fineract-20260816_101006/REPORT.md:722: postgres         | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
./audit-fineract-20260816_101006/REPORT.md:723: template0        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
./audit-fineract-20260816_101006/REPORT.md:724:                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
./audit-fineract-20260816_101006/REPORT.md:725: template1        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
./audit-fineract-20260816_101006/REPORT.md:726:                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
./audit-fineract-20260816_101006/REPORT.md:734:$ docker exec fineract-db psql -U postgres -d postgres -c \du
./audit-fineract-20260816_101006/REPORT.md:738: postgres  | Superuser, Create role, Create DB, Replication, Bypass RLS
./audit-fineract-20260816_101006/REPORT.md:745:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c \dn
./audit-fineract-20260816_101006/REPORT.md:757:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:772:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:787:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:817:## POSTGRES CONNECTIONS
./audit-fineract-20260816_101006/REPORT.md:820:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:833: postgres |                  |             |        |     1
./audit-fineract-20260816_101006/REPORT.md:834: postgres | psql             |             | active |     1
./audit-fineract-20260816_101006/REPORT.md:948:2026-08-16T03:33:30.830913984Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
./audit-fineract-20260816_101006/REPORT.md:1155:2026-08-16T03:33:32.058329410Z 	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
./audit-fineract-20260816_101006/REPORT.md:1163:2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1164:2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1165:2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1166:2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1167:2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1168:2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1169:2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1170:2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1261:2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
./audit-fineract-20260816_101006/REPORT.md:1294:	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
./audit-fineract-20260816_101006/REPORT.md:1299:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1300:	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1301:	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1302:	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1303:	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1304:	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1305:	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1306:	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1319:## POSTGRES LOGS - LAST 500 LINES
./audit-fineract-20260816_101006/REPORT.md:1323:2026-08-16T03:28:11.369628526Z The files belonging to this database system will be owned by user "postgres".
./audit-fineract-20260816_101006/REPORT.md:1332:2026-08-16T03:28:11.370821705Z fixing permissions on existing directory /var/lib/postgresql/data ... ok
./audit-fineract-20260816_101006/REPORT.md:1348:2026-08-16T03:28:12.604558830Z     pg_ctl -D /var/lib/postgresql/data -l logfile start
./audit-fineract-20260816_101006/REPORT.md:1350:2026-08-16T03:28:12.642438921Z waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1351:2026-08-16T03:28:12.643969559Z 2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1371:2026-08-16T03:28:13.236202940Z PostgreSQL init process complete; ready for start up.
./audit-fineract-20260816_101006/REPORT.md:1373:2026-08-16T03:28:13.255104630Z 2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1376:2026-08-16T03:28:13.258679671Z 2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1383:2026-08-16T03:33:30.979951447Z 	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"
./audit-fineract-20260816_101006/REPORT.md:1386:## POSTGRES AUTHENTICATION ERRORS
./audit-fineract-20260816_101006/REPORT.md:1388:The files belonging to this database system will be owned by user "postgres".
./audit-fineract-20260816_101006/REPORT.md:1389:fixing permissions on existing directory /var/lib/postgresql/data ... ok
./audit-fineract-20260816_101006/REPORT.md:1392:    pg_ctl -D /var/lib/postgresql/data -l logfile start
./audit-fineract-20260816_101006/REPORT.md:1393:waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1394:2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1396:PostgreSQL init process complete; ready for start up.
./audit-fineract-20260816_101006/REPORT.md:1397:2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1398:2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1402:	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"
./audit-fineract-20260816_101006/REPORT.md:1425:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:1456:./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:1457:./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./audit-fineract-20260816_101006/REPORT.md:1458:./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./audit-fineract-20260816_101006/REPORT.md:1459:./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./audit-fineract-20260816_101006/REPORT.md:1460:./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./audit-fineract-20260816_101006/REPORT.md:1461:./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./audit-fineract-20260816_101006/REPORT.md:1462:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1463:./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./audit-fineract-20260816_101006/REPORT.md:1464:./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./audit-fineract-20260816_101006/REPORT.md:1465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:1466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:1467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1468:./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./audit-fineract-20260816_101006/REPORT.md:1469:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:1470:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1471:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1472:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1473:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1474:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1475:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1476:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:1495:./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1497:./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./audit-fineract-20260816_101006/REPORT.md:1503:./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./audit-fineract-20260816_101006/REPORT.md:1504:./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./audit-fineract-20260816_101006/REPORT.md:1506:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./audit-fineract-20260816_101006/REPORT.md:1522:./config/docker/env/fineract-common.env:30:FINERACT_HIKARI_USERNAME=root
./audit-fineract-20260816_101006/REPORT.md:1549:./config/docker/env/fineract-mariadb.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:1555:./config/docker/env/fineract-mysql.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:1556:./config/docker/env/fineract-postgresql.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./audit-fineract-20260816_101006/REPORT.md:1557:./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:1558:./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1559:./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./audit-fineract-20260816_101006/REPORT.md:1560:./config/docker/env/fineract-postgresql.env:24:FINERACT_HIKARI_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./audit-fineract-20260816_101006/REPORT.md:1561:./config/docker/env/fineract-postgresql.env:25:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./audit-fineract-20260816_101006/REPORT.md:1562:./config/docker/env/fineract-postgresql.env:26:FINERACT_DEFAULT_TENANTDB_PORT=5432
./audit-fineract-20260816_101006/REPORT.md:1563:./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:1569:./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1595:./fineract-command-jdbc/dependencies.gradle:34:            'org.postgresql:postgresql',
./audit-fineract-20260816_101006/REPORT.md:1602:./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./audit-fineract-20260816_101006/REPORT.md:1604:./fineract-command-test/dependencies.gradle:37:            'org.postgresql:postgresql',
./audit-fineract-20260816_101006/REPORT.md:1630:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:128:        if ("org.postgresql.Driver".equals(driver)) {
./audit-fineract-20260816_101006/REPORT.md:1631:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:129:            return "jdbc:postgresql";
./audit-fineract-20260816_101006/REPORT.md:1666:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./audit-fineract-20260816_101006/REPORT.md:1669:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./audit-fineract-20260816_101006/REPORT.md:1746:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./audit-fineract-20260816_101006/REPORT.md:1747:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./audit-fineract-20260816_101006/REPORT.md:1748:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./audit-fineract-20260816_101006/REPORT.md:1753:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:24:|`org.postgresql.Driver`
./audit-fineract-20260816_101006/REPORT.md:1756:./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./audit-fineract-20260816_101006/REPORT.md:1758:./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./audit-fineract-20260816_101006/REPORT.md:1759:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1760:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1761:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./audit-fineract-20260816_101006/REPORT.md:1762:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./audit-fineract-20260816_101006/REPORT.md:1763:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./audit-fineract-20260816_101006/REPORT.md:1765:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./audit-fineract-20260816_101006/REPORT.md:1766:./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./audit-fineract-20260816_101006/REPORT.md:1768:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1777:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1790:./fineract-e2e-tests-core/build.gradle:105:    testImplementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1792:./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:50:fineract-test.db.protocol=${TESTDB_PROTOCOL:jdbc:postgresql}
./audit-fineract-20260816_101006/REPORT.md:1793:./fineract-e2e-tests-runner/build.gradle:75:    testImplementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1826:./fineract-provider/build.gradle:198:    driver 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1830:./fineract-provider/build.gradle:210:            it.moduleVersion.id.group != 'org.postgresql'
./audit-fineract-20260816_101006/REPORT.md:1835:./fineract-provider/build.gradle:241:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./audit-fineract-20260816_101006/REPORT.md:1836:./fineract-provider/build.gradle:249:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./audit-fineract-20260816_101006/REPORT.md:1845:./fineract-provider/build.gradle:351:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1898:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./audit-fineract-20260816_101006/REPORT.md:1904:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1913:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./audit-fineract-20260816_101006/REPORT.md:1927:./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./audit-fineract-20260816_101006/REPORT.md:1932:./fineract-provider/src/main/resources/application.properties:57:fineract.tenant.username=${FINERACT_DEFAULT_TENANTDB_UID:root}
./audit-fineract-20260816_101006/REPORT.md:1933:./fineract-provider/src/main/resources/application.properties:58:fineract.tenant.password=${FINERACT_DEFAULT_TENANTDB_PWD:postgres}
./audit-fineract-20260816_101006/REPORT.md:1947:./fineract-provider/src/main/resources/application.properties:471:spring.datasource.hikari.driverClassName=${FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME:org.postgresql.Driver}
./audit-fineract-20260816_101006/REPORT.md:1948:./fineract-provider/src/main/resources/application.properties:472:spring.datasource.hikari.jdbcUrl=${FINERACT_HIKARI_JDBC_URL:jdbc:postgresql://localhost:5432/fineract_tenants}
./audit-fineract-20260816_101006/REPORT.md:1949:./fineract-provider/src/main/resources/application.properties:473:spring.datasource.hikari.username=${FINERACT_HIKARI_USERNAME:root}
./audit-fineract-20260816_101006/REPORT.md:1950:./fineract-provider/src/main/resources/application.properties:474:spring.datasource.hikari.password=${FINERACT_HIKARI_PASSWORD:postgres}
./audit-fineract-20260816_101006/REPORT.md:2024:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./audit-fineract-20260816_101006/REPORT.md:2116:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./audit-fineract-20260816_101006/REPORT.md:2124:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:68:    public static final String MASTER_DB_JDBC_URL = "jdbc:postgresql://" + MASTER_DB_SERVER + ":" + MASTER_DB_SERVER_PORT + "/"
./audit-fineract-20260816_101006/REPORT.md:2125:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:77:    public static final String READONLY_DB_JDBC_URL = "jdbc:postgresql://" + READONLY_DB_SERVER + ":" + READONLY_DB_SERVER_PORT + "/"
./audit-fineract-20260816_101006/REPORT.md:2126:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:86:    public static final String MASTER_DB_DRIVER_CLASS_NAME = "org.postgresql.Driver";
./audit-fineract-20260816_101006/REPORT.md:2127:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:133:        given(databaseMetaData.getURL()).willReturn("jdbc:postgresql://localhost:5432/fineract_tenants");
./audit-fineract-20260816_101006/REPORT.md:2128:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:223:        dataSource.setDriverClassName("org.postgresql.Driver");
./audit-fineract-20260816_101006/REPORT.md:2148:./fineract-security/dependencies.gradle:29:    implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:2149:./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:26:import org.postgresql.core.Utils;
./audit-fineract-20260816_101006/REPORT.md:2161:./fineract-war/setenv.sh:25:export FINERACT_HIKARI_USERNAME="root"
./audit-fineract-20260816_101006/REPORT.md:2184:./fineract-war/setenv.sh:49:export FINERACT_DEFAULT_TENANTDB_UID="root"
./audit-fineract-20260816_101006/REPORT.md:2224:./integration-tests/build.gradle:71:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2226:./integration-tests/build.gradle:73:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2227:./integration-tests/build.gradle:78:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2281:./oauth2-tests/build.gradle:67:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2283:./oauth2-tests/build.gradle:69:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2284:./oauth2-tests/build.gradle:74:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2291:./twofactor-tests/build.gradle:64:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2293:./twofactor-tests/build.gradle:66:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2294:./twofactor-tests/build.gradle:71:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./audit-fineract-20260816_101006/REPORT.md:2308:./docker-compose.yml.mariadb-backup:32:      - FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:2314:./docker-compose.yml:30:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:2315:./docker-compose.yml:31:      FINERACT_DEFAULT_TENANTDB_PWD: postgres
./audit-fineract-20260816_101006/REPORT.md:2318:./docker-compose.yml:34:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2319:./docker-compose.yml:35:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2321:./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./audit-fineract-20260816_101006/REPORT.md:2322:./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./audit-fineract-20260816_101006/REPORT.md:2325:./fineract-audit.sh:468:    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
./audit-fineract-20260816_101006/REPORT.md:2336:./audit-fineract-20260816_101006/REPORT.md:151:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:2340:./audit-fineract-20260816_101006/REPORT.md:155:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2341:./audit-fineract-20260816_101006/REPORT.md:156:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2351:./audit-fineract-20260816_101006/REPORT.md:250:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2352:./audit-fineract-20260816_101006/REPORT.md:251:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2353:./audit-fineract-20260816_101006/REPORT.md:252:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2359:./audit-fineract-20260816_101006/REPORT.md:265:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2360:./audit-fineract-20260816_101006/REPORT.md:266:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2361:./audit-fineract-20260816_101006/REPORT.md:267:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2362:./audit-fineract-20260816_101006/REPORT.md:1163:2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2363:./audit-fineract-20260816_101006/REPORT.md:1164:2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:2364:./audit-fineract-20260816_101006/REPORT.md:1165:2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:2365:./audit-fineract-20260816_101006/REPORT.md:1166:2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:2366:./audit-fineract-20260816_101006/REPORT.md:1167:2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:2367:./audit-fineract-20260816_101006/REPORT.md:1168:2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:2368:./audit-fineract-20260816_101006/REPORT.md:1169:2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:2369:./audit-fineract-20260816_101006/REPORT.md:1170:2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:2370:./audit-fineract-20260816_101006/REPORT.md:1299:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2371:./audit-fineract-20260816_101006/REPORT.md:1300:	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:2372:./audit-fineract-20260816_101006/REPORT.md:1301:	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:2373:./audit-fineract-20260816_101006/REPORT.md:1302:	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:2374:./audit-fineract-20260816_101006/REPORT.md:1303:	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:2375:./audit-fineract-20260816_101006/REPORT.md:1304:	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:2376:./audit-fineract-20260816_101006/REPORT.md:1305:	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:2377:./audit-fineract-20260816_101006/REPORT.md:1306:	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:2378:./audit-fineract-20260816_101006/REPORT.md:1425:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2379:./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:2401:./audit-fineract-20260816_101006/REPORT.md:1456:./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:2402:./audit-fineract-20260816_101006/REPORT.md:1457:./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./audit-fineract-20260816_101006/REPORT.md:2403:./audit-fineract-20260816_101006/REPORT.md:1458:./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./audit-fineract-20260816_101006/REPORT.md:2404:./audit-fineract-20260816_101006/REPORT.md:1459:./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./audit-fineract-20260816_101006/REPORT.md:2405:./audit-fineract-20260816_101006/REPORT.md:1460:./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./audit-fineract-20260816_101006/REPORT.md:2406:./audit-fineract-20260816_101006/REPORT.md:1461:./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./audit-fineract-20260816_101006/REPORT.md:2407:./audit-fineract-20260816_101006/REPORT.md:1462:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2408:./audit-fineract-20260816_101006/REPORT.md:1463:./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./audit-fineract-20260816_101006/REPORT.md:2409:./audit-fineract-20260816_101006/REPORT.md:1464:./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./audit-fineract-20260816_101006/REPORT.md:2410:./audit-fineract-20260816_101006/REPORT.md:1465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:2411:./audit-fineract-20260816_101006/REPORT.md:1466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:2412:./audit-fineract-20260816_101006/REPORT.md:1467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2413:./audit-fineract-20260816_101006/REPORT.md:1468:./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./audit-fineract-20260816_101006/REPORT.md:2414:./audit-fineract-20260816_101006/REPORT.md:1469:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2415:./audit-fineract-20260816_101006/REPORT.md:1470:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2416:./audit-fineract-20260816_101006/REPORT.md:1471:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2417:./audit-fineract-20260816_101006/REPORT.md:1472:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2418:./audit-fineract-20260816_101006/REPORT.md:1473:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2419:./audit-fineract-20260816_101006/REPORT.md:1474:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2420:./audit-fineract-20260816_101006/REPORT.md:1475:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2421:./audit-fineract-20260816_101006/REPORT.md:1476:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2422:./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:2430:./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:2438:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:2439:./.github/workflows/build-docker.yml:23:          - db_type: postgresql
./audit-fineract-20260816_101006/REPORT.md:2440:./.github/workflows/build-docker.yml:24:            compose_file: docker-compose-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2441:./.github/workflows/build-e2e-tests.yml:28:      COMPOSE_FILE: docker-compose-postgresql-test-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:2442:./.github/workflows/build-postgresql.yml:1:name: Fineract Docker & Unit- & Integration tests - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2443:./.github/workflows/build-postgresql.yml:14:    name: PostgreSQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:2444:./.github/workflows/build-postgresql.yml:29:      COMPOSE_FILE: docker-compose-postgresql-test.yml
./audit-fineract-20260816_101006/REPORT.md:2445:./.github/workflows/build-postgresql.yml:30:      DOCKER_LOG_DIR: ci-logs/postgresql-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:2446:./.github/workflows/build-postgresql.yml:115:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:2447:./.github/workflows/build-postgresql.yml:119:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:2448:./.github/workflows/build-postgresql.yml:206:          name: test-results-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:2449:./.github/workflows/build-postgresql.yml:232:          name: server-logs-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:2450:./.github/workflows/full-build-ci.yml:82:  run-integrations-tests-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2451:./.github/workflows/full-build-ci.yml:84:    uses: ./.github/workflows/build-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2452:./.github/workflows/full-build-ci.yml:106:  run-liquibase-only-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2453:./.github/workflows/full-build-ci.yml:108:    uses: ./.github/workflows/liquibase-only-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2454:./.github/workflows/full-build-ci.yml:158:  run-integration-tests-sequentially-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2455:./.github/workflows/full-build-ci.yml:160:    uses: ./.github/workflows/run-integration-test-sequentially-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2456:./.github/workflows/liquibase-only-postgresql.yml:1:name: Fineract Liquibase Only mode - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2457:./.github/workflows/liquibase-only-postgresql.yml:18:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2458:./.github/workflows/liquibase-only-postgresql.yml:19:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2459:./.github/workflows/liquibase-only-postgresql.yml:23:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2460:./.github/workflows/liquibase-only-postgresql.yml:24:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2461:./.github/workflows/liquibase-only-postgresql.yml:25:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./audit-fineract-20260816_101006/REPORT.md:2462:./.github/workflows/liquibase-only-postgresql.yml:69:      - name: Verify PostgreSQL connection
./audit-fineract-20260816_101006/REPORT.md:2463:./.github/workflows/liquibase-only-postgresql.yml:71:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./audit-fineract-20260816_101006/REPORT.md:2464:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:2466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:2467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2468:./.github/workflows/regression-safety-db-changes.yml:77:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2469:./.github/workflows/regression-safety-db-changes.yml:78:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2470:./.github/workflows/regression-safety-db-changes.yml:82:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2471:./.github/workflows/regression-safety-db-changes.yml:83:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2472:./.github/workflows/regression-safety-db-changes.yml:85:          --health-cmd="pg_isready -q -d postgres -U root"
./audit-fineract-20260816_101006/REPORT.md:2473:./.github/workflows/regression-safety-db-changes.yml:92:      DB_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2474:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2475:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2476:./.github/workflows/regression-safety-db-changes.yml:108:        --spring.datasource.hikari.username=root
./audit-fineract-20260816_101006/REPORT.md:2477:./.github/workflows/regression-safety-db-changes.yml:109:        --spring.datasource.hikari.password=postgres
./audit-fineract-20260816_101006/REPORT.md:2478:./.github/workflows/regression-safety-db-changes.yml:112:        --fineract.tenant.username=root
./audit-fineract-20260816_101006/REPORT.md:2479:./.github/workflows/regression-safety-db-changes.yml:113:        --fineract.tenant.password=postgres
./audit-fineract-20260816_101006/REPORT.md:2480:./.github/workflows/regression-safety-db-changes.yml:163:      - name: Wait for PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2481:./.github/workflows/regression-safety-db-changes.yml:166:            echo "Waiting for postgres..."
./audit-fineract-20260816_101006/REPORT.md:2482:./.github/workflows/regression-safety-db-changes.yml:238:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2483:./.github/workflows/regression-safety-db-changes.yml:249:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2484:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2485:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2486:./.github/workflows/regression-safety-db-changes.yml:263:          --spring.datasource.hikari.username=root \
./audit-fineract-20260816_101006/REPORT.md:2487:./.github/workflows/regression-safety-db-changes.yml:264:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2488:./.github/workflows/regression-safety-db-changes.yml:267:          --fineract.tenant.username=root \
./audit-fineract-20260816_101006/REPORT.md:2489:./.github/workflows/regression-safety-db-changes.yml:268:          --fineract.tenant.password=postgres" || {
./audit-fineract-20260816_101006/REPORT.md:2490:./.github/workflows/regression-safety-db-changes.yml:333:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2491:./.github/workflows/regression-safety-db-changes.yml:343:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2492:./.github/workflows/run-integration-test-sequentially-postgresql.yml:1:name: Fineract Cargo & Unit- & Integration tests - Sequential Execution - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2493:./.github/workflows/run-integration-test-sequentially-postgresql.yml:26:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2494:./.github/workflows/run-integration-test-sequentially-postgresql.yml:27:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2495:./.github/workflows/run-integration-test-sequentially-postgresql.yml:31:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2496:./.github/workflows/run-integration-test-sequentially-postgresql.yml:32:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2497:./.github/workflows/run-integration-test-sequentially-postgresql.yml:33:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./audit-fineract-20260816_101006/REPORT.md:2498:./.github/workflows/run-integration-test-sequentially-postgresql.yml:79:      - name: Verify PostgreSQL connection
./audit-fineract-20260816_101006/REPORT.md:2499:./.github/workflows/run-integration-test-sequentially-postgresql.yml:81:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./audit-fineract-20260816_101006/REPORT.md:2500:./.github/workflows/run-integration-test-sequentially-postgresql.yml:110:          ./gradlew --no-daemon --console=plain test -x :twofactor-tests:test -x :oauth2-test:test -x :fineract-e2e-tests-runner:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2501:./.github/workflows/run-integration-test-sequentially-postgresql.yml:111:          ./gradlew --no-daemon --console=plain :twofactor-tests:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2502:./.github/workflows/run-integration-test-sequentially-postgresql.yml:112:          ./gradlew --no-daemon --console=plain :oauth2-tests:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2503:./.github/workflows/smoke-messaging.yml:22:            compose_file: docker-compose-postgresql-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:2504:./.github/workflows/smoke-messaging.yml:24:            compose_file: docker-compose-postgresql-kafka.yml
./audit-fineract-20260816_101006/REPORT.md:2505:./.github/workflows/verify-liquibase-backward-compatibility.yml:19:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2506:./.github/workflows/verify-liquibase-backward-compatibility.yml:20:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2507:./.github/workflows/verify-liquibase-backward-compatibility.yml:24:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2508:./.github/workflows/verify-liquibase-backward-compatibility.yml:25:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2509:./.github/workflows/verify-liquibase-backward-compatibility.yml:27:          --health-cmd="pg_isready -q -d postgres -U root"
./audit-fineract-20260816_101006/REPORT.md:2510:./.github/workflows/verify-liquibase-backward-compatibility.yml:34:      DB_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2511:./.github/workflows/verify-liquibase-backward-compatibility.yml:80:      - name: Wait for PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2512:./.github/workflows/verify-liquibase-backward-compatibility.yml:83:            echo "Waiting for postgres..."
./audit-fineract-20260816_101006/REPORT.md:2513:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2514:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2515:./.github/workflows/verify-liquibase-backward-compatibility.yml:120:          --spring.datasource.hikari.username=root \
./audit-fineract-20260816_101006/REPORT.md:2516:./.github/workflows/verify-liquibase-backward-compatibility.yml:121:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2517:./.github/workflows/verify-liquibase-backward-compatibility.yml:124:          --fineract.tenant.username=root \
./audit-fineract-20260816_101006/REPORT.md:2518:./.github/workflows/verify-liquibase-backward-compatibility.yml:125:          --fineract.tenant.password=postgres" &
./audit-fineract-20260816_101006/REPORT.md:2519:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2520:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2521:./.github/workflows/verify-liquibase-backward-compatibility.yml:169:          --spring.datasource.hikari.username=root \
./audit-fineract-20260816_101006/REPORT.md:2522:./.github/workflows/verify-liquibase-backward-compatibility.yml:170:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2523:./.github/workflows/verify-liquibase-backward-compatibility.yml:173:          --fineract.tenant.username=root \
./audit-fineract-20260816_101006/REPORT.md:2524:./.github/workflows/verify-liquibase-backward-compatibility.yml:174:          --fineract.tenant.password=postgres" &
./audit-fineract-20260816_101006/REPORT.md:2525:./CONTRIBUTING.md:125:  -x :oauth2-tests:test :fineract-e2e-tests-runner:test -PdbType=postgresql
./audit-fineract-20260816_101006/REPORT.md:2526:./CONTRIBUTING.md:127:in `.github/workflows/build-postgresql.yml` often take an hour or longer to complete.
./audit-fineract-20260816_101006/REPORT.md:2527:./README.md:4:[![Build](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml/badge.svg?branch=develop)](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml)
./audit-fineract-20260816_101006/REPORT.md:2528:./README.md:61:- PostgreSQL running locally, listening on port 5432 with proper permissions (see [below](#database-and-tables) for how to run PostgreSQL in Docker)
./audit-fineract-20260816_101006/REPORT.md:2529:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:2530:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:2531:./README.md:314:JMS based messaging is disabled by default. In `docker-compose-postgresql-activemq.yml` an example is shown, where ActiveMQ is enabled. In that configuration one Spring Batch Manager instance and two Spring Batch Worker instances are created.
./audit-fineract-20260816_101006/REPORT.md:2532:./README.md:327:Kafka support is also disabled by default. In `docker-compose-postgresql-kafka.yml` an example is shown, where self-hosted Kafka is enabled for both External Events and Spring Batch Remote Job execution.
./audit-fineract-20260816_101006/REPORT.md:2533:./README.md:330:An example MSK setup can be found in `docker-compose-postgresql-kafka-msk.yml`.
./audit-fineract-20260816_101006/REPORT.md:2534:./README.md:341:# start postgresql in background
./audit-fineract-20260816_101006/REPORT.md:2535:./README.md:342:docker run --name postgres -p 5432:5432 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=postgres -u nobody:nogroup -d postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2536:./README.md:344:docker rm -f postgres
./audit-fineract-20260816_101006/REPORT.md:2537:./README.md:347:Similarly, for one of the [deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL) database backends:
./audit-fineract-20260816_101006/REPORT.md:2538:./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2539:./README.md:375:* ... then PostgreSQL saves the LocalDateTime as is: 2022-08-11 17:15
./audit-fineract-20260816_101006/REPORT.md:2540:./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./audit-fineract-20260816_101006/REPORT.md:2541:./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./audit-fineract-20260816_101006/REPORT.md:2542:./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./audit-fineract-20260816_101006/REPORT.md:2543:./SECURITY.md:77:                                                          [Database (PostgreSQL)]
./audit-fineract-20260816_101006/REPORT.md:2544:./SECURITY.md:95:- **Database**: PostgreSQL recommended.
./audit-fineract-20260816_101006/REPORT.md:2545:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:214:        dependency 'org.liquibase.ext:liquibase-postgresql:4.33.0'
./audit-fineract-20260816_101006/REPORT.md:2546:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./audit-fineract-20260816_101006/REPORT.md:2547:./config/docker/compose/postgresql.yml:22:  postgresql:
./audit-fineract-20260816_101006/REPORT.md:2548:./config/docker/compose/postgresql.yml:23:    image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2549:./config/docker/compose/postgresql.yml:25:      - ${PWD}/config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:/docker-entrypoint-initdb.d/01-init.sh:Z,ro
./audit-fineract-20260816_101006/REPORT.md:2550:./config/docker/compose/postgresql.yml:28:      - ${PWD}/config/docker/env/postgresql.env
./audit-fineract-20260816_101006/REPORT.md:2551:./config/docker/compose/postgresql.yml:30:      test: [ "CMD", "pg_isready", "-q", "-d", "postgres", "-U", "root" ]
./audit-fineract-20260816_101006/REPORT.md:2552:./config/docker/env/fineract-common.env:30:FINERACT_HIKARI_USERNAME=root
./audit-fineract-20260816_101006/REPORT.md:2553:./config/docker/env/fineract-mariadb.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:2554:./config/docker/env/fineract-mysql.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:2555:./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2556:./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2557:./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./audit-fineract-20260816_101006/REPORT.md:2558:./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2559:./config/docker/env/postgresql.env:20:POSTGRES_USER=root
./audit-fineract-20260816_101006/REPORT.md:2560:./config/docker/env/postgresql.env:21:POSTGRES_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./audit-fineract-20260816_101006/REPORT.md:2561:./config/docker/env/postgresql.env:22:FINERACT_DB_USER=postgres
./audit-fineract-20260816_101006/REPORT.md:2562:./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:22:export PGPASSWORD=$POSTGRES_PASSWORD;
./audit-fineract-20260816_101006/REPORT.md:2563:./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:23:psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
./audit-fineract-20260816_101006/REPORT.md:2564:./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:2565:./docker-compose-custom.yml:23:      file: ./config/docker/compose/postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2566:./docker-compose-custom.yml:24:      service: postgresql
./audit-fineract-20260816_101006/REPORT.md:2567:./docker-compose-custom.yml:39:      - ./config/docker/env/fineract-postgresql.env
./audit-fineract-20260816_101006/REPORT.md:2568:./docker-compose-development.yml:60:      file: ./config/docker/compose/postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2569:./docker-compose-development.yml:61:      service: postgresql
./audit-fineract-20260816_101006/REPORT.md:2570:./docker-compose-development.yml:83:      - ./config/docker/env/fineract-postgresql.env
./audit-fineract-20260816_101006/REPORT.md:2571:./docker-compose-postgresql-activemq.yml:30:      file: ./config/docker/compose/postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2572:./docker-compose-postgresql-activemq.yml:31:      service: postgresql
./audit-fineract-20260816_101006/REPORT.md:2573:./docker-compose-postgresql-activemq.yml:45:      - ./config/docker/env/fineract-postgresql.env

================================================================
## MARIADB LEGACY CONFIGURATION
================================================================
./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./.github/workflows/build-docker.yml:21:          - db_type: mariadb
./.github/workflows/build-mariadb.yml:1:name: Fineract Docker & Unit- & Integration tests - MariaDB
./.github/workflows/build-mariadb.yml:14:    name: MariaDB Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-mariadb.yml:29:      COMPOSE_FILE: docker-compose-mariadb-test.yml
./.github/workflows/build-mariadb.yml:30:      DOCKER_LOG_DIR: ci-logs/mariadb-shard-${{ matrix.shard_index }}
./.github/workflows/build-mariadb.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-mariadb.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-mariadb.yml:209:          name: test-results-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mariadb.yml:235:          name: server-logs-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mysql.yml:1:name: Fineract Docker & Unit- & Integration tests - MySQL
./.github/workflows/build-mysql.yml:14:    name: MySQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-mysql.yml:29:      COMPOSE_FILE: docker-compose-mysql-test.yml
./.github/workflows/build-mysql.yml:30:      DOCKER_LOG_DIR: ci-logs/mysql-shard-${{ matrix.shard_index }}
./.github/workflows/build-mysql.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-mysql.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-mysql.yml:209:          name: test-results-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-mysql.yml:235:          name: server-logs-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/full-build-ci.yml:88:  run-integrations-tests-on-mysql:
./.github/workflows/full-build-ci.yml:90:    uses: ./.github/workflows/build-mysql.yml
./.github/workflows/full-build-ci.yml:94:  run-integrations-tests-on-mariadb:
./.github/workflows/full-build-ci.yml:96:    uses: ./.github/workflows/build-mariadb.yml
./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./README.md:130:MariaDB example:
./README.md:133:# Assumes mariadb-java-client.jar exists in current dir.
./README.md:134:# For MariaDB or MySQL, override default settings such as these:
./README.md:135:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./README.md:137:export FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://localhost:3306/fineract_tenants
./README.md:144:> Versions of mariadb driver and Fineract JARs are omitted from filenames above for brevity.
./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./README.md:198:**not** included due to license incompatibility (see LICENSE section below). To use Fineract with MySQL or MariaDB,
./README.md:350:# start mariadb in background
./README.md:351:docker run --name mariadb-12.2 -p 3306:3306 -e MARIADB_ROOT_PASSWORD=mysql -d mariadb:12.2.2 --innodb-snapshot-isolation=OFF
./README.md:353:docker rm -f mariadb-12.2
./README.md:356:Beware that this container database keeps its state inside the container and not on the host filesystem.  It is lost when you destroy (rm) this container.  This is typically fine for development.  See [Caveats: Where to Store Data on the database container documentation](https://hub.docker.com/_/mariadb) regarding how to make it persistent instead of ephemeral.
./README.md:359:MySQL/MariaDB and UTC timezone
./README.md:361:With release `1.8.0` we introduced improved date time handling in Fineract. Date time is stored in UTC, and UTC timezone enforced even on the JDBC driver, e. g. for MySQL:
./README.md:367:If you use MySQL as Fineract database, the following configuration is highly recommended:
./README.md:370:* Run the MySQL database server in UTC (if you use managed services like AWS RDS, then this should be the default anyway, but it would be good to double-check)
./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./README.md:376:* ... and MySQL saves the LocalDateTime in UTC: 2022-08-11 15:15
./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./README.md:379:If a previously used Fineract instance didn't run in UTC (backward compatibility), all prior dates will be read wrongly by MySQL. This can cause issues, when you run the database migration scripts.
./README.md:415:- **MariaDB Connector/J** (`org.mariadb.jdbc:mariadb-java-client`) — LGPL
./README.md:416:- **MySQL Connector/J** (`com.mysql:mysql-connector-j`) — GPL with FOSS exception
./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:244:        dependency ('org.mariadb.jdbc:mariadb-java-client:3.5.8') {
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:250:        dependency 'com.mysql:mysql-connector-j:9.7.0'
./config/docker/compose/mariadb.yml:19:  mariadb:
./config/docker/compose/mariadb.yml:20:    container_name: mariadb
./config/docker/compose/mariadb.yml:21:    image: mariadb:12.2
./config/docker/compose/mariadb.yml:23:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./config/docker/compose/mariadb.yml:24:      - ${PWD}/config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./config/docker/compose/mariadb.yml:25:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./config/docker/compose/mariadb.yml:28:      - ${PWD}/config/docker/env/mysql.env
./config/docker/compose/mariadb.yml:30:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./config/docker/env/fineract-mariadb.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./config/docker/env/fineract-mariadb.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://db:3306/fineract_tenants
./config/docker/env/fineract-mysql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=com.mysql.cj.jdbc.Driver
./config/docker/env/fineract-mysql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mysql://db:3306/fineract_tenants
./config/docker/env/mariadb.env:20:MARIADB_ROOT_PASSWORD=mysql
./config/docker/env/mysql.env:20:MYSQL_ROOT_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/mariadb/conf.d/mariadb_compat.cnf:16:[mysqld]
./config/docker/mysql/conf.d/server_collation.cnf:22:[mysql]
./config/docker/mysql/conf.d/server_collation.cnf:25:[mysqld]
./docker-compose-mariadb-test.yml:22:      file: ./config/docker/compose/mariadb.yml
./docker-compose-mariadb-test.yml:23:      service: mariadb
./docker-compose-mariadb-test.yml:68:      - ./config/docker/env/fineract-mariadb.env
./docker-compose-mariadb.yml:21:  mariadb:
./docker-compose-mariadb.yml:22:    container_name: mariadb
./docker-compose-mariadb.yml:23:    image: mariadb:12.2
./docker-compose-mariadb.yml:25:      - ./config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./docker-compose-mariadb.yml:26:      - ./config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./docker-compose-mariadb.yml:27:      - ./config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./docker-compose-mariadb.yml:30:      - ./config/docker/env/mariadb.env
./docker-compose-mariadb.yml:32:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./docker-compose-mysql-test.yml:22:      file: ./docker-compose-mysql.yml
./docker-compose-mysql-test.yml:23:      service: mysql
./docker-compose-mysql-test.yml:68:      - ./config/docker/env/fineract-mysql.env
./docker-compose-mysql.yml:21:  mysql:
./docker-compose-mysql.yml:22:    container_name: mysql
./docker-compose-mysql.yml:23:    image: mysql:8
./docker-compose-mysql.yml:25:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./docker-compose-mysql.yml:26:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./docker-compose-mysql.yml:29:      - ${PWD}/config/docker/env/mysql.env
./docker-compose-mysql.yml:31:      test: [ "CMD-SHELL", "mysqladmin ping -h 127.0.0.1 -uroot -p$${MYSQL_ROOT_PASSWORD}" ]
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:91:    void findLockIdsByLoanIdInOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:92:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:134:    void deleteByLoanIdInAndLockOwnerOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:135:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-command-jdbc/dependencies.gradle:54:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-command-jdbc/dependencies.gradle:55:            'com.mysql:mysql-connector-j',
./fineract-command-jdbc/dependencies.gradle:61:            'org.testcontainers:mariadb',
./fineract-command-jdbc/dependencies.gradle:62:            'org.testcontainers:mysql',
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml:42:    <changeSet author="fineract" id="command-00002" context="mysql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:25:    <changeSet author="fineract" id="command-00002" context="mysql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./fineract-command-test/dependencies.gradle:36:            'com.mysql:mysql-connector-j',
./fineract-command-test/dependencies.gradle:38:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-command-test/dependencies.gradle:56:            'org.testcontainers:mariadb',
./fineract-command-test/dependencies.gradle:57:            'org.testcontainers:mysql',
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:28:import org.testcontainers.containers.MariaDBContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:29:import org.testcontainers.containers.MySQLContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:47:    protected static final MariaDBContainer<?> MARIADB_CONTAINER = new MariaDBContainer<>(DockerImageName.parse("mariadb:12.2"))
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:52:    protected static final MySQLContainer<?> MYSQL_CONTAINER = new MySQLContainer<>(DockerImageName.parse("mysql:8")).withNetwork(network)
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:58:        // mariadb(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:59:        // mysql(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:79:    protected static void mariadb(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:80:        MARIADB_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:82:        registry.add("spring.datasource.driver-class-name", MARIADB_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:83:        registry.add("spring.datasource.username", MARIADB_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:84:        registry.add("spring.datasource.password", MARIADB_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:85:        registry.add("spring.datasource.url", MARIADB_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:86:        registry.add("spring.datasource.platform", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:87:        registry.add("spring.liquibase.contexts", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:91:    protected static void mysql(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:92:        MYSQL_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:94:        registry.add("spring.datasource.driver-class-name", MYSQL_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:95:        registry.add("spring.datasource.username", MYSQL_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:96:        registry.add("spring.datasource.password", MYSQL_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:97:        registry.add("spring.datasource.url", MYSQL_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:98:        registry.add("spring.datasource.platform", () -> "mysql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:99:        registry.add("spring.liquibase.contexts", () -> "mysql");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:131:        if ("com.mysql.cj.jdbc.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:132:            return "jdbc:mysql";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:134:        if ("org.mariadb.jdbc.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:135:            return "jdbc:mariadb";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/persistence/DatabaseSelectingPersistenceUnitPostProcessor.java:31:    private static final Map<DatabaseType, String> TARGET_DATABASE_MAP = Map.of(DatabaseType.MYSQL, TargetDatabase.MySQL,
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/PaginationHelper.java:49:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DataSourcePerTenantServiceFactory.java:103:        // https://github.com/brettwooldridge/HikariCP/wiki/MySQL-Configuration
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:55:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:68:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:83:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:93:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:101:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:115:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:125:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:135:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:145:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:155:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:165:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:176:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:186:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:196:        if (databaseTypeResolver.isMySQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:283:            case MYSQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:284:                // Mariadb
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:287:                    // Mysql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:298:            case MYSQL -> " DATE_ADD(" + dateColumn + ", INTERVAL 1 DAY) ";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:312:     * For MySQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:315:     * <li>MySQL does not support array parameters, so each ID must be bound as an individual parameter.</li>
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:327:            case MYSQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:342:     * For MySQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:366:            case MYSQL -> ids.toArray();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:23:    MYSQL, //
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:27:    public boolean isMySql() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:28:        return this == MYSQL;
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:31:    private static final Map<String, DatabaseType> DRIVER_MAPPING = Map.of("org.mariadb.jdbc.Driver", DatabaseType.MYSQL,
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:64:    public boolean isMySQL() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:65:        return DatabaseType.MYSQL == currentDatabaseType.get();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:42:            return (value != null && dialect.isMySql()) ? (Boolean.TRUE.equals(value) ? 1 : 0) : super.toJdbcValueImpl(dialect, value);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:50:            return dialect.isMySql() && value instanceof Boolean ? (Boolean.TRUE.equals(value) ? 1 : 0)
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:112:    // /* *** MYSQL *** */
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:140:                // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:149:                        // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:180:        return isBooleanType() || (dialect.isMySql() && this == TINYINT);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:29:public class MySQLQueryService implements DatabaseQueryService {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:34:    public MySQLQueryService(DatabaseTypeResolver databaseTypeResolver) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:40:        return databaseTypeResolver.isMySQL();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:79:        // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:222:        if (columnType.isDecimalType()) { // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:28:    void shouldResolveBooleanTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:29:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOLEAN", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:34:    void shouldResolveBoolTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:35:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOL", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:40:    void shouldResolveBitTypeNameForMySql() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:41:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BIT", true);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:74:    void markEventsSentOnMySqlUsesInClauseWithIndividualBindParameters() {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:75:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-db/mifospltaform-tenants-first-time-install.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/mifospltaform-tenants-first-time-install.sql:95:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./fineract-db/mifospltaform-tenants-first-time-install.sql:121:(1,'default','default','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306',NULL,'root','mysql',1,5,30000,1,60,1,50,1,40,20,10,60,34000,60000);
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:57:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:69:INSERT INTO `tenants` VALUES (1,'default','Default Demo Tenant','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306','root','mysql',1);
./fineract-db/multi-tenant-demo-backups/bare-bones-demo/bk_bare_bones_demo.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/bk_mifostenant_default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/ceda/bk_ceda_trial.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/ceda/bk_core_with_custom_and_coa.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/default-demo/bk_mifostenant-default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/multi-tenant-demo-backups/latam-demo/bk_latam.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./fineract-db/old-schema-files/0001a-mifosplatform-core-ddl-latest.sql:154:/* used to link MySql tables to Mifos X application tables for additional data needs */
./fineract-db/old-schema-files/0002-mifosx-base-reference-data-utf8.sql:20:﻿-- currency symbols may not apply through command line on windows so use a different client like mysql workbench
./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:24:|mysql
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:9:|org.mariadb.jdbc.Driver
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:14:|jdbc:mariadb://localhost:3306/fineract_tenants
./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:24:|mysql
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:18:|`org.mariadb.jdbc.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:19:|MySQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:21:|`com.mysql.jdbc.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:22:|MySQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:79:* `mysql` - only set when the database is a MySQL compatible database (e.g. MariaDB)
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:111:2. Upgrading database from MySQL 5.7 as advised to Maria DB 10.6, fails. If we
./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./fineract-doc/src/docs/en/chapters/architecture/technology.adoc:11:* MySQL: http://www.oracle.com/us/products/mysql/overview/index.html
./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:80:NOTE: The binary distribution does not include MySQL Connector/J (GPL) or MariaDB Connector/J (LGPL) due to license incompatibilities with the Apache License 2.0.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:444:mysql -u root -p fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:145:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:164:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:192:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:464:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:468:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:495:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:517:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:521:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:594:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:598:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:616:mysql -u root -pmysql -e "DROP DATABASE fineract_default;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:617:mysql -u root -pmysql -e "DROP DATABASE fineract_tenants;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:639:mysql -u root -pmysql fineract_default -e "SHOW PROCESSLIST;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:642:mysql -u root -pmysql fineract_default -e "KILL <process_id>;"
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:704:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:709:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:714:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:719:mysql -u root -pmysql fineract_default -e \
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:18:ContainerDb_Ext(mysqlDb, "Database", "MySQL")
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:27:Rel(store, mysqlDb, "read/writes", "JDBC")
./fineract-e2e-tests-core/build.gradle:106:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./fineract-e2e-tests-runner/build.gradle:76:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:43:  <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:74:  <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:157:  <changeSet author="fineract" id="5" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:47:  <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:56:  <changeSet author="fineract" id="4" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml:31:    <changeSet author="fineract" id="2" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml:65:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:27:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:91:    <changeSet author="fineract" id="3" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0011_set_datetime_precision.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml:49:    <changeSet author="fineract" id="1" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:190:    <!-- Create m_loan_originator table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:191:    <changeSet id="loan-origination-011" author="fineract" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:308:    <!-- Create m_loan_originator_mapping table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:309:    <changeSet id="loan-origination-015" author="fineract" context="mysql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:25:    <!-- Create m_wc_loan_originator_mapping table - MySQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:26:    <changeSet id="wc-loan-origination-001" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:25:    <changeSet author="fineract" id="1001-1" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:54:    <changeSet id="1001-4" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml:73:    <changeSet author="fineract" id="1002-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml:60:    <changeSet author="fineract" id="2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml:48:    <changeSet id="2" author="fineract" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml:67:    <changeSet author="fineract" id="1016-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml:47:    <changeSet author="fineract" id="1021-2" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml:39:    <changeSet author="fineract" id="1029-3-mysql" context="mysql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml:45:    <changeSet id="2-mysql" author="fineract" context="mysql">
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml:56:    <changeSet author="fineract" id="1744116182-4-my" context="mysql">
./fineract-provider/build.gradle:184:project.ext.mysqlUser='root'
./fineract-provider/build.gradle:185:project.ext.mysqlPassword='mysql'
./fineract-provider/build.gradle:197:    driver 'org.mariadb.jdbc:mariadb-java-client'
./fineract-provider/build.gradle:199:    driver 'com.mysql:mysql-connector-j'
./fineract-provider/build.gradle:201:    bootRunDriver 'org.mariadb.jdbc:mariadb-java-client'
./fineract-provider/build.gradle:202:    bootRunDriver 'com.mysql:mysql-connector-j'
./fineract-provider/build.gradle:223:    description = "Creates the MariaDB Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:225:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:231:    description = "Drops the specified MariaDB database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:233:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:254:tasks.register('createMySQLDB') {
./fineract-provider/build.gradle:255:    description = "Creates the MySQL Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:257:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./fineract-provider/build.gradle:262:tasks.register('dropMySQLDB') {
./fineract-provider/build.gradle:263:    description = "Drops the specified MySQL database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:265:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./fineract-provider/build.gradle:272:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./fineract-provider/build.gradle:274:        sql.execute('UPDATE fineract_tenants.tenants SET schema_server = \'localhost\', schema_server_port = \'3306\', schema_username = \'mifos\', schema_password = \'mysql\' WHERE id=1;')
./fineract-provider/build.gradle:367:                    username project.ext.mysqlUser
./fineract-provider/build.gradle:368:                    password project.ext.mysqlPassword
./fineract-provider/dependencies.gradle:231:            'org.mariadb.jdbc:mariadb-java-client',
./fineract-provider/dependencies.gradle:232:            'com.mysql:mysql-connector-j',
./fineract-provider/src/main/java/org/apache/fineract/ServerApplication.java:32: * The DataSource used is a to a "normal" external database (not use MariaDB4j). This DataSource can be configured with
./fineract-provider/src/main/java/org/apache/fineract/accounting/journalentry/service/JournalEntryRunningBalanceUpdateServiceImpl.java:126:                                                                                  // MySQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:146:        // https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:147:        // TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/AbandonedConnectionCleanupShutdownListener.java:49:         * AbandonedConnectionCleanupThread.shutdown(); tomcat memoroy leak with mysql connector. With Drizzle not
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/api/DatatablesApiResource.java:68:        The datatables API allows you to plug-in your own tables (MySql) that have a relationship to a Apache Fineract \
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtil.java:274:     * (MySQL/MariaDB) — quoting is required only when the column name contains a space or other character that would
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:235:                if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:263:                if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:279:            if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:842:        boolean afterChanged = after != null && databaseTypeResolver.isMySQL();
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:852:            if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:888:        String schemaSql = databaseTypeResolver.isMySQL() ? "i.TABLE_SCHEMA = SCHEMA()"
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:1090:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/ScheduledJobRunnerConfig.java:48:        // a new MariaDB incrementer that's incompatible with Spring Batch 4.x
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:21:import static org.springframework.batch.support.DatabaseType.MARIADB;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:22:import static org.springframework.batch.support.DatabaseType.MYSQL;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:32:import org.springframework.jdbc.support.incrementer.MySQLMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:46:     * HSQL, MySQL, SQL Server and Sybase), and should be fine for use with Spring Batch meta data as long as the
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:59:        if (databaseType == MYSQL || databaseType == MARIADB) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:60:            MySQLMaxValueIncrementer mySQLMaxValueIncrementer = new MySQLMaxValueIncrementer(dataSource, incrementerName,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:62:            mySQLMaxValueIncrementer.setUseNewConnection(true);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:63:            return mySQLMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/domain/JobExecutionRepository.java:192:            } else if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/aggregationjob/JournalEntryAggregationJobReader.java:85:        String aggregateFunction = databaseTypeResolver.isMySQL()
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:59:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:77:        if (databaseTypeResolver.isMySQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:30:    public static final String MYSQL_DATE_FORMAT = "yyyy-MM-dd";
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:33:     * get the current date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:40:     * get the yesterday's date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:47:     * get the tomorrow's date as string using the mysql date format yyyy-MM-dd
./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:403:                || containsDuplicateShortnameErrorForMySQL(realCause)) {
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:422:    private static boolean containsDuplicateShortnameErrorForMySQL(Throwable realCause) {
./fineract-provider/src/main/resources/application.properties:493:# https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./fineract-provider/src/main/resources/application.properties:494:# TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:25:    <property name="current_date" value="CURDATE()" context="mysql"/>
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:28:    <property name="uuid" value="uuid()" context="mysql"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0001_initial_schema.xml:42:            <column defaultValue="mysql" name="schema_password" type="VARCHAR(100)">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml:38:        <sql dbms="mysql,mariadb">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0011_standardize_character_set_and_collation.xml:26:        <sql dbms="mysql,mariadb">ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;</sql>
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8837:    <changeSet author="fineract" id="883-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8843:    <changeSet author="fineract" id="884-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12014:    <changeSet author="fineract" id="40-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12481:    <changeSet author="fineract" id="41-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml:28:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:24:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:247:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml:47:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:26:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:58:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:91:    <changeSet author="fineract" id="7" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:117:    <changeSet id="11" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml:107:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:26:    <changeSet id="client-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:45:    <changeSet id="loan-7" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:64:    <changeSet id="loan-transaction-13" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:83:    <changeSet author="fineract" id="client-transaction-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:122:    <changeSet id="client-transaction-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:144:    <changeSet author="fineract" id="floating-rate-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:170:    <changeSet id="floating-rate-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:193:    <changeSet author="fineract" id="floating-rate-period-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:219:    <changeSet id="floating-rate-period-4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:26:    <changeSet author="fineract" id="journal-entry-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:57:    <changeSet id="journal-entry-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0029_add_delinquency_buckets.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:25:    <changeSet author="fineract" id="business_date-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:56:    <changeSet id="business_date-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:25:    <changeSet author="fineract" id="client_identifier-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:56:    <changeSet id="client_identifier-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:25:    <changeSet author="fineract" id="loan_repayment_schedule-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:56:    <changeSet id="loan_repayment_schedule-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:77:    <changeSet author="fineract" id="loan_repayment_schedule_history-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:89:    <changeSet id="loan_repayment_schedule_history-2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:25:    <changeSet author="fineract" id="note-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:56:    <changeSet id="note-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:25:    <changeSet author="fineract" id="calendar-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:56:    <changeSet id="calendar-5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:25:    <changeSet author="fineract" id="portfolio_command_source-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:40:    <changeSet id="portfolio_command_source-3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0042_table_report_query_fix.xml:26:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0044_table_report_query_fix.xml:26:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0045_external_event_table_data_binary.xml:29:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0048_rework_loan_account_locks.xml:34:    <changeSet author="fineract" id="10" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0052_loan_transaction_chargeback.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:54:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:41:   <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0073_add_result_status_code_to_command_source.xml:32:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:36:    <changeSet author="fineract" id="22" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:48:    <changeSet author="fineract" id="3" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:60:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:72:    <changeSet author="fineract" id="25" context="mysql" runOnChange="true">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:85:    <changeSet author="fineract" id="6" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:99:    <changeSet author="fineract" id="27" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0096_modify_created_and_sent_at_date_external_events.xml:35:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0103_modify_parameter_json_column_custom_job_parameters.xml:36:    <changeSet author="fineract" id="2-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:32:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:95:    <changeSet author="fineract" id="4" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:97:            org/springframework/batch/core/migration/5.0/migration-mysql.sql
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:58:    <changeSet author="fineract" id="1" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:71:    <changeSet author="fineract" id="2" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:82:    <changeSet author="fineract" id="3" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0117_set_datetime_precision.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:48:    <changeSet id="2" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:102:    <changeSet id="3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:120:    <changeSet id="4" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:138:    <changeSet id="5" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:156:    <changeSet id="6" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:174:    <changeSet id="7" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:192:    <changeSet id="8" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0136_loan_reaging_parameters.xml:47:    <changeSet id="2-mysql" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0146_add_final_constraints.xml:28:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:54:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:59:    <changeSet id="3" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:109:    <changeSet author="fineract" id="6" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0162_add_additional_audit_fields_to_term_variations.xml:58:    <changeSet author="fineract" id="3" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0167_create_m_calendar_instance_index.xml:36:    <changeSet author="fineract" id="1" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:56:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:111:    <changeSet author="fineract" id="5" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0177_acc_journal_entry_index.xml:35:    <changeSet author="fineract" id="2-mysql" runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:56:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:111:    <changeSet author="fineract" id="5" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0192_create_loan_approved_amount_history.xml:45:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:55:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:117:    <changeSet id="5" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:137:    <changeSet id="7" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:157:    <changeSet id="9" author="fineract" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:116:    <changeSet id="6" author="fineract" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:165:    <changeSet id="7" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:175:    <changeSet id="8" author="fineract"  context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:226:    <changeSet id="9" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:236:    <changeSet id="10" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:256:    <changeSet id="12" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:276:    <changeSet id="14" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:296:    <changeSet id="16" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:316:    <changeSet id="18" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:336:    <changeSet id="20" author="fineract"  runInTransaction="false" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0204_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_buybacks.xml:1573:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0206_transaction_summary_with_asset_owner_classification_name_bug_fix.xml:1572:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0209_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_asset_sales.xml:1572:    <changeSet author="fineract" id="1-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0213_transaction_summary_adding_originators.xml:1336:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0214_trial_balance_summary_adding_originators.xml:25:    <changeSet author="fineract" id="1771416501209-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0215_transaction_summary_reports_add_buydown_fee_types.xml:1336:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0218_standardize_character_set_and_collation.xml:26:        <sql dbms="mysql,mariadb">ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;</sql>
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0221_transaction_summary_reports_fix_after_originator_details.xml:1337:    <changeSet author="fineract" id="2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0222_transaction_summary_reports_fix_after_originator_details.xml:1337:    <changeSet author="fineract" id="1771414888988-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0223_trial_balance_summary_rename_originators_column.xml:25:    <changeSet author="fineract" id="1771416501209-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0226_trial_balance_summary_fix_originator_join_conditions.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0229_trial_balance_summary_fix_empty_space.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0230_add_forgot_password.xml:24:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0233_backfill_repayment_start_date_type_on_loan.xml:26:    <changeSet author="fineract" id="0233-step-2-backfill-repayment-start-date-type-mysql-mariadb" dbms="mysql,mariadb"
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0235_transaction_summary_reports_buydown_fee_allocation.xml:1337:    <changeSet author="fineract" id="0235-buydown-fee-allocation-asset-owner-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0236_transaction_summary_reports_fix_for_cap_income_amortization_duplicates.xml:1367:    <changeSet author="fineract" id="0236-fix-cap-income-amortization-duplicates-mysql" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0237_trial_balance_summary_report_update_originator_inline_join.xml:26:    <changeSet author="fineract" id="0237-1" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0238_transaction_summary_report_update_originator_inline_join.xml:1348:    <changeSet author="fineract" id="0238-2" context="mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:26:    <changeSet author="fineract" id="1" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:34:    <changeSet author="fineract" id="2" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:41:    <changeSet author="fineract" id="3" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:52:    <changeSet author="fineract" id="5" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:60:    <changeSet author="fineract" id="6" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:68:    <changeSet author="fineract" id="7" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:76:    <changeSet author="fineract" id="8" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:84:    <changeSet author="fineract" id="9" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:92:    <changeSet author="fineract" id="10" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:100:    <changeSet author="fineract" id="11" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:108:    <changeSet author="fineract" id="12" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:116:    <changeSet author="fineract" id="13" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:124:    <changeSet author="fineract" id="14" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:132:    <changeSet author="fineract" id="16" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml:140:    <changeSet author="fineract" id="17" context="mysql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_update_m_tellers_unique_key.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./fineract-provider/src/main/resources/sql/migrations/sample_data/barebones_db.sql:22:-- Server version:               5.6.33-log - MySQL Community Server (GPL)
./fineract-provider/src/main/resources/sql/migrations/sample_data/load_sample_data.sql:22:-- Server version:               5.6.33-log - MySQL Community Server (GPL)
./fineract-provider/src/main/resources/static/legacy-docs/apiLive.htm:36317:						(MySql) that have a relationship to a Apache Fineract core table. For
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:63:    void testRetrieveAllPendingWithMySQL() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:67:        // Simulate MySQL environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:68:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:79:        // Verify MySQL specific syntax (LIMIT 10)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:80:        assertTrue(executedSql.contains("LIMIT 0,10"), "SQL should contain MySQL LIMIT clause: " + executedSql);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:89:        when(databaseTypeResolver.isMySQL()).thenReturn(false);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:126:        // Simulate MySQL environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:127:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:137:        // Verify MySQL specific syntax (LIMIT 1)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:138:        assertTrue(executedSql.contains("LIMIT 0,1"), "SQL should contain MySQL LIMIT 1 clause");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:200:        when(searchUtil.findFiltered(any(), any())).thenReturn(ResultsetColumnHeaderData.basic("id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:231:        headers.add(ResultsetColumnHeaderData.basic("id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:232:        headers.add(ResultsetColumnHeaderData.basic("loan_id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:240:        headers.add(ResultsetColumnHeaderData.basic("client_id", "bigint", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:241:        headers.add(ResultsetColumnHeaderData.basic("Gender_cd_Question", "int", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:242:        headers.add(ResultsetColumnHeaderData.basic("Some Decimal", "decimal", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtilTest.java:243:        headers.add(ResultsetColumnHeaderData.basic("Birth Date", "date", DatabaseType.MYSQL));
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:193:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:256:    void testCreateDatatableUsesUtf8mb4UnicodeCiForMySql() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:278:        when(databaseTypeResolver.isMySQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:279:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImplTest.java:299:                "MySQL table creation must include utf8mb4 charset and utf8mb4_unicode_ci collation");
./fineract-provider/src/test/resources/application-test.properties:39:fineract.tenant.password=mysql
./fineract-provider/src/test/resources/application-test.properties:299:spring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver
./fineract-provider/src/test/resources/application-test.properties:300:spring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants
./fineract-provider/src/test/resources/application-test.properties:302:spring.datasource.hikari.password=mysql
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:64:      | ["conv('a',16,2)=conv('a',16,2)" ,"MYSQL"]                               | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:65:      | ["connection_id()=connection_id()" ,"MYSQL"]                             | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:66:      | ["crc32('MySQL')=crc32('MySQL')" ,"MYSQL"]                               | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:44:        if (databaseTypeResolver.isMySQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:45:            return escapeMySQLLiteral(literal);
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:60:     * Escapes a string literal for MySQL/MariaDB using native MySQL standard escaping rules. This method replaces the
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:63:     * According to MySQL documentation, the following characters need to be escaped: - Single quote (') -> \' - Double
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:69:     * @return the escaped string literal safe for MySQL/MariaDB SQL queries
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:71:    private String escapeMySQLLiteral(String literal) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:137:        if (databaseTypeResolver.isMySQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:138:            // MySQL/MariaDB uses backticks for identifier quoting
./fineract-war/setenv.sh:23:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME="org.mariadb.jdbc.Driver"
./fineract-war/setenv.sh:24:export FINERACT_HIKARI_JDBC_URL="jdbc:mariadb://fineractmysql:3306/fineract_tenants"
./fineract-war/setenv.sh:47:export FINERACT_DEFAULT_TENANTDB_HOSTNAME="fineractmysql"
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:142:    <!-- Add UTC datetime columns for audit fields (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:143:    <changeSet author="fineract" id="wclp-0001-4" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:49:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:50:    <changeSet author="fineract" id="wcl-0002-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:110:    <!-- Add UTC datetime columns for m_wc_loan_balance (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:111:    <changeSet author="fineract" id="wcl-0005-1-balance-utc-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:184:    <!-- Add UTC datetime columns for audit on payment allocation rule (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:185:    <changeSet author="fineract" id="wcl-0005-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:244:    <!-- Add UTC datetime columns for m_wc_loan_note (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:245:    <changeSet author="fineract" id="wcl-0005-5-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0008_delinquency_for_working_capital_loans.xml:76:    <changeSet author="fineract" id="create-m-delinquency-payment-rule-table-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0009_wc_loan_amortization_model.xml:65:    <changeSet author="fineract" id="wcl-0008-4-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:70:    <changeSet author="fineract" id="wcl-0008-2-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:206:    <changeSet author="fineract" id="wcl-0008-11-mysql" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:78:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:79:    <changeSet author="fineract" id="wcl-0014-3" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:58:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:59:    <changeSet author="fineract" id="wcl-0015-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:81:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:82:    <changeSet author="fineract" id="1774944425269-1" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:64:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:65:    <changeSet author="fineract" id="wcl-0025-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:65:    <changeSet id="wclp-0028-2-add-wc-delinquency-utc-columns-mysql" author="fineract" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0034_wc_loan_discount_transaction.xml:90:    <changeSet id="1776424466408-1" author="fineract" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0036_wc_loan_period_payment_rate_change.xml:64:    <changeSet author="fineract" id="wcl-0036-2-audit-columns-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0042_wc_loan_charge.xml:87:    <changeSet author="fineract" id="1779376048661-1" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:56:    <!-- Add UTC datetime columns for audit (MySQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:57:    <changeSet author="fineract" id="wcl-0045-2" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0047_wc_loan_near_breach_action.xml:54:    <changeSet author="fineract" id="wcl-0045-2-audit-columns-my" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0049_wc_loan_breach_reset.xml:54:    <changeSet author="fineract" id="wcl-0049-4" context="mysql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0063_wc_loan_charge_off.xml:41:            <!-- INT (not BIGINT) to match m_code_value.id: MySQL requires identical types on FK columns. -->
./integration-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./integration-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./integration-tests/build.gradle:72:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./integration-tests/build.gradle:73:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/build.gradle:78:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:352:     * UC5: Test database-specific escaping through API behavior for MySQL/MariaDB
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:355:    void uc5_testMySQLEscapingThroughAPI() {
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:356:        log.info("Testing MySQL/MariaDB escaping behavior through API");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:358:        // Test MySQL special characters in parameters
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:372:            log.info("MySQL/MariaDB special characters safely escaped");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:376:                    "Should not get SQL syntax error for MySQL escaping test. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:380:            log.info("MySQL/MariaDB escaping prevented SQL injection with validation error");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/OfficeTest.java:117:     * <li>MySQL/MariaDB dual-table probe</li>
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/OfficeTest.java:135:     * Without the whitelist fix, orderBy input is concatenated into SQL before ColumnValidator runs, so MariaDB
./kubernetes/fineract-server-deployment.yml:60:          command: ['sh', '-c', 'echo -e "Checking for the availability of MYSQL server deployment"; while ! nc -z "fineractmysql" 3306; do sleep 1; printf "-"; done; echo -e " >> MYSQL server has started";']
./kubernetes/fineract-server-deployment.yml:91:          value: org.mariadb.jdbc.Driver
./kubernetes/fineract-server-deployment.yml:93:          value: jdbc:mariadb://fineractmysql:3306/fineract_tenants
./kubernetes/fineract-server-deployment.yml:105:          value: fineractmysql
./kubernetes/fineractmysql-configmap.yml:23:  name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:23:  name: fineractmysql-pv-volume
./kubernetes/fineractmysql-deployment.yml:40:  name: fineractmysql-pv-claim
./kubernetes/fineractmysql-deployment.yml:56:  name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:64:    tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:74:  name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:79:      tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:86:        tier: fineractmysql
./kubernetes/fineractmysql-deployment.yml:89:        - image: mariadb:12.2
./kubernetes/fineractmysql-deployment.yml:90:          name: mysql
./kubernetes/fineractmysql-deployment.yml:101:            - name: MARIADB_ROOT_PASSWORD
./kubernetes/fineractmysql-deployment.yml:108:              command: ["sh","-c","mariadb -uroot -p${MARIADB_ROOT_PASSWORD} -e 'SELECT 1'"]
./kubernetes/fineractmysql-deployment.yml:116:                - mariadb -uroot -p${MARIADB_ROOT_PASSWORD} -e 'SELECT 1'
./kubernetes/fineractmysql-deployment.yml:122:              name: fineractmysql
./kubernetes/fineractmysql-deployment.yml:124:            - name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:126:            - name: fineractmysql-persistent-storage
./kubernetes/fineractmysql-deployment.yml:127:              mountPath: /var/lib/mysql/
./kubernetes/fineractmysql-deployment.yml:129:        - name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:131:            name: fineractmysql-initdb
./kubernetes/fineractmysql-deployment.yml:132:        - name: fineractmysql-persistent-storage
./kubernetes/fineractmysql-deployment.yml:134:            claimName: fineractmysql-pv-claim
./kubernetes/kubectl-shutdown.sh:29:echo "Deleting fineractmysql..."
./kubernetes/kubectl-shutdown.sh:30:kubectl delete -f fineractmysql-deployment.yml --ignore-not-found=true
./kubernetes/kubectl-shutdown.sh:31:kubectl delete -f fineractmysql-configmap.yml --ignore-not-found=true
./kubernetes/kubectl-startup.sh:25:kubectl apply -f fineractmysql-configmap.yml
./kubernetes/kubectl-startup.sh:28:echo "Starting fineractmysql..."
./kubernetes/kubectl-startup.sh:29:kubectl apply -f fineractmysql-deployment.yml
./kubernetes/kubectl-startup.sh:31:echo "Waiting for fineractmysql to be ready..."
./kubernetes/kubectl-startup.sh:32:kubectl wait --for=condition=ready pod -l tier=fineractmysql --timeout=300s
./oauth2-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./oauth2-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./oauth2-tests/build.gradle:68:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./oauth2-tests/build.gradle:69:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./oauth2-tests/build.gradle:74:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./scripts/check-liquibase-ddl-safety.sh:312:    # MySQL DATETIME defaults to precision 0. Use DATETIME(6) explicitly in
./scripts/check-liquibase-ddl-safety.sh:317:            "Use DATETIME(6) instead of DATETIME; MySQL DATETIME defaults to precision 0" \
./scripts/check-liquibase-ddl-safety.sh:324:            "Use DATETIME(6) instead of DATETIME in raw SQL blocks; MySQL DATETIME defaults to precision 0" \
./scripts/check-liquibase-ddl-safety.sh:482:    MD_REPORT+="- **Instead of DATETIME**: Use \`DATETIME(6)\` to preserve MySQL microsecond precision"$'\n'
./twofactor-tests/build.gradle:37:    driver 'com.mysql:mysql-connector-j'
./twofactor-tests/build.gradle:38:    driver 'org.mariadb.jdbc:mariadb-java-client'
./twofactor-tests/build.gradle:65:                } else if ('mysql'.equalsIgnoreCase(dbType)) {
./twofactor-tests/build.gradle:66:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=com.mysql.cj.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mysql://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./twofactor-tests/build.gradle:71:                jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.mariadb.jdbc.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:mariadb://localhost:3306/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=mysql -Dfineract.tenant.host=localhost -Dfineract.tenant.port=3306 -Dfineract.tenant.username=root -Dfineract.tenant.password=mysql'
./fix-fineract.sh:20:echo "=== 4. Attente que MariaDB soit opérationnelle sur le port 3306 ==="
./fix-fineract.sh:21:until docker compose exec fineract-db mariadb-admin ping -h localhost --silent 2>/dev/null; do
./fix-fineract.sh:22:    echo "En attente de l'initialisation complète de MariaDB..."
./fix-fineract.sh:26:echo "✔ MariaDB est prête et accepte les connexions !"
./docker-compose.yml.mariadb-backup:4:    image: mariadb:10.9
./docker-compose.yml.mariadb-backup:7:      MARIADB_ROOT_PASSWORD: mysql
./docker-compose.yml.mariadb-backup:8:      MARIADB_DATABASE: fineract_tenants
./docker-compose.yml.mariadb-backup:9:      MARIADB_USER: fineract
./docker-compose.yml.mariadb-backup:10:      MARIADB_PASSWORD: fineract
./docker-compose.yml.mariadb-backup:12:      - fineract_db_data:/var/lib/mysql
./docker-compose.yml.mariadb-backup:16:      test: ["CMD", "mysqladmin", "ping", "-h", "localhost", "-u", "root", "-pmysql"]
./docker-compose.yml.mariadb-backup:33:      - FINERACT_DEFAULT_TENANTDB_PWD=mysql
./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./fineract-audit.sh:452:section "MARIADB LEGACY CONFIGURATION"
./fineract-audit.sh:458:    'fineractmysql|jdbc:mariadb|org\.mariadb|MARIADB|mysql' \
./fineract-audit.sh:526:    docker-compose.yml.mariadb-backup \
./fineract-audit.sh:634:echo "[A5] Detecting legacy MariaDB configuration..."
./fineract-audit.sh:636:MARIADB_COUNT="$(
./fineract-audit.sh:641:        'jdbc:mariadb|fineractmysql|org\.mariadb' \
./fineract-audit.sh:645:echo "Repository files containing MariaDB configuration: $MARIADB_COUNT"
./fineract-audit.sh:703:L9 = Legacy MariaDB/MySQL configuration collision
./audit-fineract-20260816_101006/REPORT.md:111:?? docker-compose.yml.mariadb-backup
./audit-fineract-20260816_101006/REPORT.md:167:./docker-compose-mariadb-test.yml
./audit-fineract-20260816_101006/REPORT.md:168:./docker-compose-mariadb.yml
./audit-fineract-20260816_101006/REPORT.md:169:./docker-compose-mysql-test.yml
./audit-fineract-20260816_101006/REPORT.md:170:./docker-compose-mysql.yml
./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:1435:./.github/workflows/build-docker.yml:21:          - db_type: mariadb
./audit-fineract-20260816_101006/REPORT.md:1436:./.github/workflows/build-mariadb.yml:1:name: Fineract Docker & Unit- & Integration tests - MariaDB
./audit-fineract-20260816_101006/REPORT.md:1437:./.github/workflows/build-mariadb.yml:14:    name: MariaDB Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:1438:./.github/workflows/build-mariadb.yml:29:      COMPOSE_FILE: docker-compose-mariadb-test.yml
./audit-fineract-20260816_101006/REPORT.md:1439:./.github/workflows/build-mariadb.yml:30:      DOCKER_LOG_DIR: ci-logs/mariadb-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:1440:./.github/workflows/build-mariadb.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1441:./.github/workflows/build-mariadb.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1442:./.github/workflows/build-mariadb.yml:209:          name: test-results-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1443:./.github/workflows/build-mariadb.yml:235:          name: server-logs-mariadb-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1444:./.github/workflows/build-mysql.yml:1:name: Fineract Docker & Unit- & Integration tests - MySQL
./audit-fineract-20260816_101006/REPORT.md:1445:./.github/workflows/build-mysql.yml:14:    name: MySQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:1446:./.github/workflows/build-mysql.yml:29:      COMPOSE_FILE: docker-compose-mysql-test.yml
./audit-fineract-20260816_101006/REPORT.md:1447:./.github/workflows/build-mysql.yml:30:      DOCKER_LOG_DIR: ci-logs/mysql-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:1448:./.github/workflows/build-mysql.yml:118:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1449:./.github/workflows/build-mysql.yml:122:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'mysql -uroot -p"$MYSQL_ROOT_PASSWORD" fineract_default -e "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:1450:./.github/workflows/build-mysql.yml:209:          name: test-results-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1451:./.github/workflows/build-mysql.yml:235:          name: server-logs-mysql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:1452:./.github/workflows/full-build-ci.yml:88:  run-integrations-tests-on-mysql:
./audit-fineract-20260816_101006/REPORT.md:1453:./.github/workflows/full-build-ci.yml:90:    uses: ./.github/workflows/build-mysql.yml
./audit-fineract-20260816_101006/REPORT.md:1454:./.github/workflows/full-build-ci.yml:94:  run-integrations-tests-on-mariadb:
./audit-fineract-20260816_101006/REPORT.md:1455:./.github/workflows/full-build-ci.yml:96:    uses: ./.github/workflows/build-mariadb.yml
./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:1478:./README.md:130:MariaDB example:
./audit-fineract-20260816_101006/REPORT.md:1479:./README.md:133:# Assumes mariadb-java-client.jar exists in current dir.
./audit-fineract-20260816_101006/REPORT.md:1480:./README.md:134:# For MariaDB or MySQL, override default settings such as these:
./audit-fineract-20260816_101006/REPORT.md:1481:./README.md:135:export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./audit-fineract-20260816_101006/REPORT.md:1483:./README.md:137:export FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://localhost:3306/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1484:./README.md:144:> Versions of mariadb driver and Fineract JARs are omitted from filenames above for brevity.
./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:1486:./README.md:198:**not** included due to license incompatibility (see LICENSE section below). To use Fineract with MySQL or MariaDB,
./audit-fineract-20260816_101006/REPORT.md:1487:./README.md:350:# start mariadb in background
./audit-fineract-20260816_101006/REPORT.md:1488:./README.md:351:docker run --name mariadb-12.2 -p 3306:3306 -e MARIADB_ROOT_PASSWORD=mysql -d mariadb:12.2.2 --innodb-snapshot-isolation=OFF
./audit-fineract-20260816_101006/REPORT.md:1489:./README.md:353:docker rm -f mariadb-12.2
./audit-fineract-20260816_101006/REPORT.md:1490:./README.md:356:Beware that this container database keeps its state inside the container and not on the host filesystem.  It is lost when you destroy (rm) this container.  This is typically fine for development.  See [Caveats: Where to Store Data on the database container documentation](https://hub.docker.com/_/mariadb) regarding how to make it persistent instead of ephemeral.
./audit-fineract-20260816_101006/REPORT.md:1491:./README.md:359:MySQL/MariaDB and UTC timezone
./audit-fineract-20260816_101006/REPORT.md:1492:./README.md:361:With release `1.8.0` we introduced improved date time handling in Fineract. Date time is stored in UTC, and UTC timezone enforced even on the JDBC driver, e. g. for MySQL:
./audit-fineract-20260816_101006/REPORT.md:1493:./README.md:367:If you use MySQL as Fineract database, the following configuration is highly recommended:
./audit-fineract-20260816_101006/REPORT.md:1494:./README.md:370:* Run the MySQL database server in UTC (if you use managed services like AWS RDS, then this should be the default anyway, but it would be good to double-check)
./audit-fineract-20260816_101006/REPORT.md:1495:./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1496:./README.md:376:* ... and MySQL saves the LocalDateTime in UTC: 2022-08-11 15:15
./audit-fineract-20260816_101006/REPORT.md:1497:./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./audit-fineract-20260816_101006/REPORT.md:1498:./README.md:379:If a previously used Fineract instance didn't run in UTC (backward compatibility), all prior dates will be read wrongly by MySQL. This can cause issues, when you run the database migration scripts.
./audit-fineract-20260816_101006/REPORT.md:1501:./README.md:415:- **MariaDB Connector/J** (`org.mariadb.jdbc:mariadb-java-client`) — LGPL
./audit-fineract-20260816_101006/REPORT.md:1502:./README.md:416:- **MySQL Connector/J** (`com.mysql:mysql-connector-j`) — GPL with FOSS exception
./audit-fineract-20260816_101006/REPORT.md:1503:./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./audit-fineract-20260816_101006/REPORT.md:1504:./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./audit-fineract-20260816_101006/REPORT.md:1505:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:244:        dependency ('org.mariadb.jdbc:mariadb-java-client:3.5.8') {
./audit-fineract-20260816_101006/REPORT.md:1507:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:250:        dependency 'com.mysql:mysql-connector-j:9.7.0'
./audit-fineract-20260816_101006/REPORT.md:1508:./config/docker/compose/mariadb.yml:19:  mariadb:
./audit-fineract-20260816_101006/REPORT.md:1509:./config/docker/compose/mariadb.yml:20:    container_name: mariadb
./audit-fineract-20260816_101006/REPORT.md:1510:./config/docker/compose/mariadb.yml:21:    image: mariadb:12.2
./audit-fineract-20260816_101006/REPORT.md:1511:./config/docker/compose/mariadb.yml:23:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./audit-fineract-20260816_101006/REPORT.md:1512:./config/docker/compose/mariadb.yml:24:      - ${PWD}/config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./audit-fineract-20260816_101006/REPORT.md:1513:./config/docker/compose/mariadb.yml:25:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./audit-fineract-20260816_101006/REPORT.md:1514:./config/docker/compose/mariadb.yml:28:      - ${PWD}/config/docker/env/mysql.env
./audit-fineract-20260816_101006/REPORT.md:1515:./config/docker/compose/mariadb.yml:30:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./audit-fineract-20260816_101006/REPORT.md:1544:./config/docker/env/fineract-mariadb.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./audit-fineract-20260816_101006/REPORT.md:1545:./config/docker/env/fineract-mariadb.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.mariadb.jdbc.Driver
./audit-fineract-20260816_101006/REPORT.md:1546:./config/docker/env/fineract-mariadb.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mariadb://db:3306/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1547:./config/docker/env/fineract-mariadb.env:23:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./audit-fineract-20260816_101006/REPORT.md:1548:./config/docker/env/fineract-mariadb.env:24:FINERACT_DEFAULT_TENANTDB_PORT=3306
./audit-fineract-20260816_101006/REPORT.md:1549:./config/docker/env/fineract-mariadb.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:1550:./config/docker/env/fineract-mysql.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./audit-fineract-20260816_101006/REPORT.md:1551:./config/docker/env/fineract-mysql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=com.mysql.cj.jdbc.Driver
./audit-fineract-20260816_101006/REPORT.md:1552:./config/docker/env/fineract-mysql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:mysql://db:3306/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1553:./config/docker/env/fineract-mysql.env:23:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./audit-fineract-20260816_101006/REPORT.md:1554:./config/docker/env/fineract-mysql.env:24:FINERACT_DEFAULT_TENANTDB_PORT=3306
./audit-fineract-20260816_101006/REPORT.md:1555:./config/docker/env/fineract-mysql.env:25:FINERACT_DEFAULT_TENANTDB_UID=root
./audit-fineract-20260816_101006/REPORT.md:1564:./config/docker/env/mariadb.env:20:MARIADB_ROOT_PASSWORD=mysql
./audit-fineract-20260816_101006/REPORT.md:1565:./config/docker/env/mysql.env:20:MYSQL_ROOT_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./audit-fineract-20260816_101006/REPORT.md:1566:./config/docker/mariadb/conf.d/mariadb_compat.cnf:16:[mysqld]
./audit-fineract-20260816_101006/REPORT.md:1567:./config/docker/mysql/conf.d/server_collation.cnf:22:[mysql]
./audit-fineract-20260816_101006/REPORT.md:1568:./config/docker/mysql/conf.d/server_collation.cnf:25:[mysqld]
./audit-fineract-20260816_101006/REPORT.md:1570:./docker-compose-mariadb-test.yml:22:      file: ./config/docker/compose/mariadb.yml
./audit-fineract-20260816_101006/REPORT.md:1571:./docker-compose-mariadb-test.yml:23:      service: mariadb
./audit-fineract-20260816_101006/REPORT.md:1572:./docker-compose-mariadb-test.yml:68:      - ./config/docker/env/fineract-mariadb.env
./audit-fineract-20260816_101006/REPORT.md:1573:./docker-compose-mariadb.yml:21:  mariadb:
./audit-fineract-20260816_101006/REPORT.md:1574:./docker-compose-mariadb.yml:22:    container_name: mariadb
./audit-fineract-20260816_101006/REPORT.md:1575:./docker-compose-mariadb.yml:23:    image: mariadb:12.2
./audit-fineract-20260816_101006/REPORT.md:1576:./docker-compose-mariadb.yml:25:      - ./config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./audit-fineract-20260816_101006/REPORT.md:1577:./docker-compose-mariadb.yml:26:      - ./config/docker/mariadb/conf.d/mariadb_compat.cnf:/etc/mysql/conf.d/mariadb_compat.cnf:ro
./audit-fineract-20260816_101006/REPORT.md:1578:./docker-compose-mariadb.yml:27:      - ./config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./audit-fineract-20260816_101006/REPORT.md:1579:./docker-compose-mariadb.yml:30:      - ./config/docker/env/mariadb.env
./audit-fineract-20260816_101006/REPORT.md:1580:./docker-compose-mariadb.yml:32:      test: [ "CMD", "healthcheck.sh", "--su-mysql", "--connect", "--innodb_initialized" ]
./audit-fineract-20260816_101006/REPORT.md:1581:./docker-compose-mysql-test.yml:22:      file: ./docker-compose-mysql.yml
./audit-fineract-20260816_101006/REPORT.md:1582:./docker-compose-mysql-test.yml:23:      service: mysql
./audit-fineract-20260816_101006/REPORT.md:1583:./docker-compose-mysql-test.yml:68:      - ./config/docker/env/fineract-mysql.env
./audit-fineract-20260816_101006/REPORT.md:1584:./docker-compose-mysql.yml:21:  mysql:
./audit-fineract-20260816_101006/REPORT.md:1585:./docker-compose-mysql.yml:22:    container_name: mysql
./audit-fineract-20260816_101006/REPORT.md:1586:./docker-compose-mysql.yml:23:    image: mysql:8
./audit-fineract-20260816_101006/REPORT.md:1587:./docker-compose-mysql.yml:25:      - ${PWD}/config/docker/mysql/conf.d/server_collation.cnf:/etc/mysql/conf.d/server_collation.cnf:ro
./audit-fineract-20260816_101006/REPORT.md:1588:./docker-compose-mysql.yml:26:      - ${PWD}/config/docker/mysql/docker-entrypoint-initdb.d:/docker-entrypoint-initdb.d:Z,ro
./audit-fineract-20260816_101006/REPORT.md:1589:./docker-compose-mysql.yml:29:      - ${PWD}/config/docker/env/mysql.env
./audit-fineract-20260816_101006/REPORT.md:1590:./docker-compose-mysql.yml:31:      test: [ "CMD-SHELL", "mysqladmin ping -h 127.0.0.1 -uroot -p$${MYSQL_ROOT_PASSWORD}" ]
./audit-fineract-20260816_101006/REPORT.md:1591:./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:91:    void findLockIdsByLoanIdInOnMySqlUsesInClauseWithIndividualBindParameters() {
./audit-fineract-20260816_101006/REPORT.md:1592:./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:92:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./audit-fineract-20260816_101006/REPORT.md:1593:./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:134:    void deleteByLoanIdInAndLockOwnerOnMySqlUsesInClauseWithIndividualBindParameters() {
./audit-fineract-20260816_101006/REPORT.md:1594:./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:135:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./audit-fineract-20260816_101006/REPORT.md:1596:./fineract-command-jdbc/dependencies.gradle:54:            'org.mariadb.jdbc:mariadb-java-client',
./audit-fineract-20260816_101006/REPORT.md:1597:./fineract-command-jdbc/dependencies.gradle:55:            'com.mysql:mysql-connector-j',
./audit-fineract-20260816_101006/REPORT.md:1598:./fineract-command-jdbc/dependencies.gradle:61:            'org.testcontainers:mariadb',
./audit-fineract-20260816_101006/REPORT.md:1599:./fineract-command-jdbc/dependencies.gradle:62:            'org.testcontainers:mysql',
./audit-fineract-20260816_101006/REPORT.md:1600:./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml:42:    <changeSet author="fineract" id="command-00002" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1601:./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:25:    <changeSet author="fineract" id="command-00002" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1602:./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./audit-fineract-20260816_101006/REPORT.md:1603:./fineract-command-test/dependencies.gradle:36:            'com.mysql:mysql-connector-j',
./audit-fineract-20260816_101006/REPORT.md:1605:./fineract-command-test/dependencies.gradle:38:            'org.mariadb.jdbc:mariadb-java-client',
./audit-fineract-20260816_101006/REPORT.md:1606:./fineract-command-test/dependencies.gradle:56:            'org.testcontainers:mariadb',
./audit-fineract-20260816_101006/REPORT.md:1607:./fineract-command-test/dependencies.gradle:57:            'org.testcontainers:mysql',
./audit-fineract-20260816_101006/REPORT.md:1608:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:28:import org.testcontainers.containers.MariaDBContainer;
./audit-fineract-20260816_101006/REPORT.md:1609:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:29:import org.testcontainers.containers.MySQLContainer;
./audit-fineract-20260816_101006/REPORT.md:1610:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:47:    protected static final MariaDBContainer<?> MARIADB_CONTAINER = new MariaDBContainer<>(DockerImageName.parse("mariadb:12.2"))
./audit-fineract-20260816_101006/REPORT.md:1611:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:52:    protected static final MySQLContainer<?> MYSQL_CONTAINER = new MySQLContainer<>(DockerImageName.parse("mysql:8")).withNetwork(network)
./audit-fineract-20260816_101006/REPORT.md:1612:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:58:        // mariadb(registry);
./audit-fineract-20260816_101006/REPORT.md:1613:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:59:        // mysql(registry);
./audit-fineract-20260816_101006/REPORT.md:1614:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:79:    protected static void mariadb(DynamicPropertyRegistry registry) {
./audit-fineract-20260816_101006/REPORT.md:1615:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:80:        MARIADB_CONTAINER.start();
./audit-fineract-20260816_101006/REPORT.md:1616:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:82:        registry.add("spring.datasource.driver-class-name", MARIADB_CONTAINER::getDriverClassName);
./audit-fineract-20260816_101006/REPORT.md:1617:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:83:        registry.add("spring.datasource.username", MARIADB_CONTAINER::getUsername);
./audit-fineract-20260816_101006/REPORT.md:1618:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:84:        registry.add("spring.datasource.password", MARIADB_CONTAINER::getPassword);
./audit-fineract-20260816_101006/REPORT.md:1619:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:85:        registry.add("spring.datasource.url", MARIADB_CONTAINER::getJdbcUrl);
./audit-fineract-20260816_101006/REPORT.md:1620:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:86:        registry.add("spring.datasource.platform", () -> "mysql");
./audit-fineract-20260816_101006/REPORT.md:1621:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:87:        registry.add("spring.liquibase.contexts", () -> "mysql");
./audit-fineract-20260816_101006/REPORT.md:1622:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:91:    protected static void mysql(DynamicPropertyRegistry registry) {
./audit-fineract-20260816_101006/REPORT.md:1623:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:92:        MYSQL_CONTAINER.start();
./audit-fineract-20260816_101006/REPORT.md:1624:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:94:        registry.add("spring.datasource.driver-class-name", MYSQL_CONTAINER::getDriverClassName);
./audit-fineract-20260816_101006/REPORT.md:1625:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:95:        registry.add("spring.datasource.username", MYSQL_CONTAINER::getUsername);
./audit-fineract-20260816_101006/REPORT.md:1626:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:96:        registry.add("spring.datasource.password", MYSQL_CONTAINER::getPassword);
./audit-fineract-20260816_101006/REPORT.md:1627:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:97:        registry.add("spring.datasource.url", MYSQL_CONTAINER::getJdbcUrl);
./audit-fineract-20260816_101006/REPORT.md:1628:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:98:        registry.add("spring.datasource.platform", () -> "mysql");
./audit-fineract-20260816_101006/REPORT.md:1629:./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:99:        registry.add("spring.liquibase.contexts", () -> "mysql");
./audit-fineract-20260816_101006/REPORT.md:1632:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:131:        if ("com.mysql.cj.jdbc.Driver".equals(driver)) {
./audit-fineract-20260816_101006/REPORT.md:1633:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:132:            return "jdbc:mysql";
./audit-fineract-20260816_101006/REPORT.md:1634:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:134:        if ("org.mariadb.jdbc.Driver".equals(driver)) {
./audit-fineract-20260816_101006/REPORT.md:1635:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:135:            return "jdbc:mariadb";
./audit-fineract-20260816_101006/REPORT.md:1636:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/persistence/DatabaseSelectingPersistenceUnitPostProcessor.java:31:    private static final Map<DatabaseType, String> TARGET_DATABASE_MAP = Map.of(DatabaseType.MYSQL, TargetDatabase.MySQL,
./audit-fineract-20260816_101006/REPORT.md:1637:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/PaginationHelper.java:49:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1638:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DataSourcePerTenantServiceFactory.java:103:        // https://github.com/brettwooldridge/HikariCP/wiki/MySQL-Configuration
./audit-fineract-20260816_101006/REPORT.md:1639:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:55:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1640:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:68:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1641:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:83:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1642:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:93:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1643:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:101:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1644:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:115:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1645:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:125:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1646:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:135:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1647:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:145:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1648:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:155:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1649:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:165:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1650:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:176:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1651:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:186:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1652:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:196:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1653:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:283:            case MYSQL -> {
./audit-fineract-20260816_101006/REPORT.md:1654:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:284:                // Mariadb
./audit-fineract-20260816_101006/REPORT.md:1655:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:287:                    // Mysql
./audit-fineract-20260816_101006/REPORT.md:1656:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:298:            case MYSQL -> " DATE_ADD(" + dateColumn + ", INTERVAL 1 DAY) ";
./audit-fineract-20260816_101006/REPORT.md:1657:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:312:     * For MySQL:
./audit-fineract-20260816_101006/REPORT.md:1658:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:315:     * <li>MySQL does not support array parameters, so each ID must be bound as an individual parameter.</li>
./audit-fineract-20260816_101006/REPORT.md:1659:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:327:            case MYSQL -> {
./audit-fineract-20260816_101006/REPORT.md:1660:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:342:     * For MySQL:
./audit-fineract-20260816_101006/REPORT.md:1661:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:366:            case MYSQL -> ids.toArray();
./audit-fineract-20260816_101006/REPORT.md:1662:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:23:    MYSQL, //
./audit-fineract-20260816_101006/REPORT.md:1663:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:27:    public boolean isMySql() {
./audit-fineract-20260816_101006/REPORT.md:1664:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:28:        return this == MYSQL;
./audit-fineract-20260816_101006/REPORT.md:1665:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:31:    private static final Map<String, DatabaseType> DRIVER_MAPPING = Map.of("org.mariadb.jdbc.Driver", DatabaseType.MYSQL,
./audit-fineract-20260816_101006/REPORT.md:1666:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./audit-fineract-20260816_101006/REPORT.md:1667:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:64:    public boolean isMySQL() {
./audit-fineract-20260816_101006/REPORT.md:1668:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:65:        return DatabaseType.MYSQL == currentDatabaseType.get();
./audit-fineract-20260816_101006/REPORT.md:1669:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./audit-fineract-20260816_101006/REPORT.md:1670:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:42:            return (value != null && dialect.isMySql()) ? (Boolean.TRUE.equals(value) ? 1 : 0) : super.toJdbcValueImpl(dialect, value);
./audit-fineract-20260816_101006/REPORT.md:1671:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:50:            return dialect.isMySql() && value instanceof Boolean ? (Boolean.TRUE.equals(value) ? 1 : 0)
./audit-fineract-20260816_101006/REPORT.md:1672:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:112:    // /* *** MYSQL *** */
./audit-fineract-20260816_101006/REPORT.md:1673:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:140:                // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./audit-fineract-20260816_101006/REPORT.md:1674:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:149:                        // NOTE: make MySQL systems happy aka TINYINT vs BOOLEAN issue!
./audit-fineract-20260816_101006/REPORT.md:1675:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:180:        return isBooleanType() || (dialect.isMySql() && this == TINYINT);
./audit-fineract-20260816_101006/REPORT.md:1676:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:29:public class MySQLQueryService implements DatabaseQueryService {
./audit-fineract-20260816_101006/REPORT.md:1677:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:34:    public MySQLQueryService(DatabaseTypeResolver databaseTypeResolver) {
./audit-fineract-20260816_101006/REPORT.md:1678:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/MySQLQueryService.java:40:        return databaseTypeResolver.isMySQL();
./audit-fineract-20260816_101006/REPORT.md:1679:./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:79:        // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./audit-fineract-20260816_101006/REPORT.md:1680:./fineract-core/src/main/java/org/apache/fineract/infrastructure/dataqueries/data/ResultsetColumnHeaderData.java:222:        if (columnType.isDecimalType()) { // Refer org.drizzle.jdbc.internal.mysql.MySQLType.java
./audit-fineract-20260816_101006/REPORT.md:1681:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:28:    void shouldResolveBooleanTypeNameForMySql() {
./audit-fineract-20260816_101006/REPORT.md:1682:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:29:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOLEAN", true);
./audit-fineract-20260816_101006/REPORT.md:1683:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:34:    void shouldResolveBoolTypeNameForMySql() {
./audit-fineract-20260816_101006/REPORT.md:1684:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:35:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BOOL", true);
./audit-fineract-20260816_101006/REPORT.md:1685:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:40:    void shouldResolveBitTypeNameForMySql() {
./audit-fineract-20260816_101006/REPORT.md:1686:./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaTypeTest.java:41:        JdbcJavaType jdbcJavaType = JdbcJavaType.getByTypeName(DatabaseType.MYSQL, "BIT", true);
./audit-fineract-20260816_101006/REPORT.md:1687:./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:74:    void markEventsSentOnMySqlUsesInClauseWithIndividualBindParameters() {
./audit-fineract-20260816_101006/REPORT.md:1688:./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:75:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.MYSQL);
./audit-fineract-20260816_101006/REPORT.md:1689:./fineract-db/mifospltaform-tenants-first-time-install.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1690:./fineract-db/mifospltaform-tenants-first-time-install.sql:95:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./audit-fineract-20260816_101006/REPORT.md:1691:./fineract-db/mifospltaform-tenants-first-time-install.sql:121:(1,'default','default','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306',NULL,'root','mysql',1,5,30000,1,60,1,50,1,40,20,10,60,34000,60000);
./audit-fineract-20260816_101006/REPORT.md:1692:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1693:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:57:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./audit-fineract-20260816_101006/REPORT.md:1694:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:69:INSERT INTO `tenants` VALUES (1,'default','Default Demo Tenant','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306','root','mysql',1);
./audit-fineract-20260816_101006/REPORT.md:1695:./fineract-db/multi-tenant-demo-backups/bare-bones-demo/bk_bare_bones_demo.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1696:./fineract-db/multi-tenant-demo-backups/bk_mifostenant_default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1697:./fineract-db/multi-tenant-demo-backups/ceda/bk_ceda_trial.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1698:./fineract-db/multi-tenant-demo-backups/ceda/bk_core_with_custom_and_coa.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1699:./fineract-db/multi-tenant-demo-backups/default-demo/bk_mifostenant-default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1700:./fineract-db/multi-tenant-demo-backups/latam-demo/bk_latam.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1701:./fineract-db/old-schema-files/0001a-mifosplatform-core-ddl-latest.sql:154:/* used to link MySql tables to Mifos X application tables for additional data needs */
./audit-fineract-20260816_101006/REPORT.md:1702:./fineract-db/old-schema-files/0002-mifosx-base-reference-data-utf8.sql:20:﻿-- currency symbols may not apply through command line on windows so use a different client like mysql workbench
./audit-fineract-20260816_101006/REPORT.md:1707:./fineract-doc/src/docs/en/chapters/appendix/properties-database.adoc:24:|mysql
./audit-fineract-20260816_101006/REPORT.md:1722:./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:9:|org.mariadb.jdbc.Driver
./audit-fineract-20260816_101006/REPORT.md:1724:./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:14:|jdbc:mariadb://localhost:3306/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1727:./fineract-doc/src/docs/en/chapters/appendix/properties-pool.adoc:24:|mysql
./audit-fineract-20260816_101006/REPORT.md:1746:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./audit-fineract-20260816_101006/REPORT.md:1747:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./audit-fineract-20260816_101006/REPORT.md:1748:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./audit-fineract-20260816_101006/REPORT.md:1749:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:18:|`org.mariadb.jdbc.Driver`
./audit-fineract-20260816_101006/REPORT.md:1750:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:19:|MySQL
./audit-fineract-20260816_101006/REPORT.md:1751:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:21:|`com.mysql.jdbc.Driver`
./audit-fineract-20260816_101006/REPORT.md:1752:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:22:|MySQL
./audit-fineract-20260816_101006/REPORT.md:1754:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:79:* `mysql` - only set when the database is a MySQL compatible database (e.g. MariaDB)
./audit-fineract-20260816_101006/REPORT.md:1755:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:111:2. Upgrading database from MySQL 5.7 as advised to Maria DB 10.6, fails. If we
./audit-fineract-20260816_101006/REPORT.md:1756:./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./audit-fineract-20260816_101006/REPORT.md:1757:./fineract-doc/src/docs/en/chapters/architecture/technology.adoc:11:* MySQL: http://www.oracle.com/us/products/mysql/overview/index.html
./audit-fineract-20260816_101006/REPORT.md:1758:./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./audit-fineract-20260816_101006/REPORT.md:1759:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1760:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1761:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./audit-fineract-20260816_101006/REPORT.md:1762:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./audit-fineract-20260816_101006/REPORT.md:1763:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./audit-fineract-20260816_101006/REPORT.md:1764:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:80:NOTE: The binary distribution does not include MySQL Connector/J (GPL) or MariaDB Connector/J (LGPL) due to license incompatibilities with the Apache License 2.0.
./audit-fineract-20260816_101006/REPORT.md:1765:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./audit-fineract-20260816_101006/REPORT.md:1766:./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./audit-fineract-20260816_101006/REPORT.md:1767:./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:444:mysql -u root -p fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1768:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1769:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:145:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1770:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:164:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1771:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:192:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1772:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:464:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1773:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:468:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1774:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:495:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1775:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:517:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1776:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:521:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1777:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1778:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:594:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1779:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:598:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1780:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:616:mysql -u root -pmysql -e "DROP DATABASE fineract_default;"
./audit-fineract-20260816_101006/REPORT.md:1781:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:617:mysql -u root -pmysql -e "DROP DATABASE fineract_tenants;"
./audit-fineract-20260816_101006/REPORT.md:1782:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:639:mysql -u root -pmysql fineract_default -e "SHOW PROCESSLIST;"
./audit-fineract-20260816_101006/REPORT.md:1783:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:642:mysql -u root -pmysql fineract_default -e "KILL <process_id>;"
./audit-fineract-20260816_101006/REPORT.md:1784:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:704:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1785:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:709:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1786:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:714:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1787:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:719:mysql -u root -pmysql fineract_default -e \
./audit-fineract-20260816_101006/REPORT.md:1788:./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:18:ContainerDb_Ext(mysqlDb, "Database", "MySQL")
./audit-fineract-20260816_101006/REPORT.md:1789:./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:27:Rel(store, mysqlDb, "read/writes", "JDBC")
./audit-fineract-20260816_101006/REPORT.md:1791:./fineract-e2e-tests-core/build.gradle:106:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./audit-fineract-20260816_101006/REPORT.md:1794:./fineract-e2e-tests-runner/build.gradle:76:    testImplementation 'org.mariadb.jdbc:mariadb-java-client'
./audit-fineract-20260816_101006/REPORT.md:1795:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:43:  <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1796:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:74:  <changeSet author="fineract" id="3" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1797:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:157:  <changeSet author="fineract" id="5" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1798:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:47:  <changeSet author="fineract" id="3" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1799:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:56:  <changeSet author="fineract" id="4" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1800:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml:31:    <changeSet author="fineract" id="2" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1801:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml:65:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1802:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:27:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1803:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:91:    <changeSet author="fineract" id="3" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1804:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0011_set_datetime_precision.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1805:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml:25:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1806:./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml:49:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1807:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:190:    <!-- Create m_loan_originator table - MySQL -->
./audit-fineract-20260816_101006/REPORT.md:1808:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:191:    <changeSet id="loan-origination-011" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1809:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:308:    <!-- Create m_loan_originator_mapping table - MySQL -->
./audit-fineract-20260816_101006/REPORT.md:1810:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:309:    <changeSet id="loan-origination-015" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1811:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:25:    <!-- Create m_wc_loan_originator_mapping table - MySQL -->
./audit-fineract-20260816_101006/REPORT.md:1812:./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:26:    <changeSet id="wc-loan-origination-001" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1813:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:25:    <changeSet author="fineract" id="1001-1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1814:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:54:    <changeSet id="1001-4" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1815:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml:73:    <changeSet author="fineract" id="1002-2" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1816:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml:60:    <changeSet author="fineract" id="2" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1817:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml:48:    <changeSet id="2" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1818:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml:67:    <changeSet author="fineract" id="1016-2" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1819:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml:47:    <changeSet author="fineract" id="1021-2" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1820:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml:39:    <changeSet author="fineract" id="1029-3-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1821:./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml:45:    <changeSet id="2-mysql" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1822:./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml:56:    <changeSet author="fineract" id="1744116182-4-my" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1823:./fineract-provider/build.gradle:184:project.ext.mysqlUser='root'
./audit-fineract-20260816_101006/REPORT.md:1824:./fineract-provider/build.gradle:185:project.ext.mysqlPassword='mysql'
./audit-fineract-20260816_101006/REPORT.md:1825:./fineract-provider/build.gradle:197:    driver 'org.mariadb.jdbc:mariadb-java-client'
./audit-fineract-20260816_101006/REPORT.md:1827:./fineract-provider/build.gradle:199:    driver 'com.mysql:mysql-connector-j'
./audit-fineract-20260816_101006/REPORT.md:1828:./fineract-provider/build.gradle:201:    bootRunDriver 'org.mariadb.jdbc:mariadb-java-client'
./audit-fineract-20260816_101006/REPORT.md:1829:./fineract-provider/build.gradle:202:    bootRunDriver 'com.mysql:mysql-connector-j'
./audit-fineract-20260816_101006/REPORT.md:1831:./fineract-provider/build.gradle:223:    description = "Creates the MariaDB Database. Needs database name to be passed (like: -PdbName=someDBname)"
./audit-fineract-20260816_101006/REPORT.md:1832:./fineract-provider/build.gradle:225:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./audit-fineract-20260816_101006/REPORT.md:1833:./fineract-provider/build.gradle:231:    description = "Drops the specified MariaDB database. The database name has to be passed (like: -PdbName=someDBname)"
./audit-fineract-20260816_101006/REPORT.md:1834:./fineract-provider/build.gradle:233:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./audit-fineract-20260816_101006/REPORT.md:1837:./fineract-provider/build.gradle:254:tasks.register('createMySQLDB') {
./audit-fineract-20260816_101006/REPORT.md:1838:./fineract-provider/build.gradle:255:    description = "Creates the MySQL Database. Needs database name to be passed (like: -PdbName=someDBname)"
./audit-fineract-20260816_101006/REPORT.md:1839:./fineract-provider/build.gradle:257:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./audit-fineract-20260816_101006/REPORT.md:1840:./fineract-provider/build.gradle:262:tasks.register('dropMySQLDB') {
./audit-fineract-20260816_101006/REPORT.md:1841:./fineract-provider/build.gradle:263:    description = "Drops the specified MySQL database. The database name has to be passed (like: -PdbName=someDBname)"
./audit-fineract-20260816_101006/REPORT.md:1842:./fineract-provider/build.gradle:265:        def sql = Sql.newInstance('jdbc:mysql://localhost:3306/', mysqlUser, mysqlPassword, 'com.mysql.cj.jdbc.Driver')
./audit-fineract-20260816_101006/REPORT.md:1843:./fineract-provider/build.gradle:272:        def sql = Sql.newInstance('jdbc:mariadb://localhost:3306/', mysqlUser, mysqlPassword, 'org.mariadb.jdbc.Driver')
./audit-fineract-20260816_101006/REPORT.md:1844:./fineract-provider/build.gradle:274:        sql.execute('UPDATE fineract_tenants.tenants SET schema_server = \'localhost\', schema_server_port = \'3306\', schema_username = \'mifos\', schema_password = \'mysql\' WHERE id=1;')
./audit-fineract-20260816_101006/REPORT.md:1846:./fineract-provider/build.gradle:367:                    username project.ext.mysqlUser
./audit-fineract-20260816_101006/REPORT.md:1847:./fineract-provider/build.gradle:368:                    password project.ext.mysqlPassword
./audit-fineract-20260816_101006/REPORT.md:1848:./fineract-provider/dependencies.gradle:231:            'org.mariadb.jdbc:mariadb-java-client',
./audit-fineract-20260816_101006/REPORT.md:1849:./fineract-provider/dependencies.gradle:232:            'com.mysql:mysql-connector-j',
./audit-fineract-20260816_101006/REPORT.md:1850:./fineract-provider/src/main/java/org/apache/fineract/ServerApplication.java:32: * The DataSource used is a to a "normal" external database (not use MariaDB4j). This DataSource can be configured with
./audit-fineract-20260816_101006/REPORT.md:1851:./fineract-provider/src/main/java/org/apache/fineract/accounting/journalentry/service/JournalEntryRunningBalanceUpdateServiceImpl.java:126:                                                                                  // MySQL
./audit-fineract-20260816_101006/REPORT.md:1895:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:146:        // https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./audit-fineract-20260816_101006/REPORT.md:1896:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/config/CompatibilityConfig.java:147:        // TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./audit-fineract-20260816_101006/REPORT.md:1897:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/AbandonedConnectionCleanupShutdownListener.java:49:         * AbandonedConnectionCleanupThread.shutdown(); tomcat memoroy leak with mysql connector. With Drizzle not
./audit-fineract-20260816_101006/REPORT.md:1898:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./audit-fineract-20260816_101006/REPORT.md:1899:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/api/DatatablesApiResource.java:68:        The datatables API allows you to plug-in your own tables (MySql) that have a relationship to a Apache Fineract \
./audit-fineract-20260816_101006/REPORT.md:1900:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtil.java:274:     * (MySQL/MariaDB) — quoting is required only when the column name contains a space or other character that would
./audit-fineract-20260816_101006/REPORT.md:1901:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:235:                if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1902:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:263:                if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1903:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:279:            if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1904:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1905:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:842:        boolean afterChanged = after != null && databaseTypeResolver.isMySQL();
./audit-fineract-20260816_101006/REPORT.md:1906:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:852:            if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1907:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:888:        String schemaSql = databaseTypeResolver.isMySQL() ? "i.TABLE_SCHEMA = SCHEMA()"
./audit-fineract-20260816_101006/REPORT.md:1908:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:1090:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1909:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/ScheduledJobRunnerConfig.java:48:        // a new MariaDB incrementer that's incompatible with Spring Batch 4.x
./audit-fineract-20260816_101006/REPORT.md:1910:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:21:import static org.springframework.batch.support.DatabaseType.MARIADB;
./audit-fineract-20260816_101006/REPORT.md:1911:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:22:import static org.springframework.batch.support.DatabaseType.MYSQL;
./audit-fineract-20260816_101006/REPORT.md:1912:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:32:import org.springframework.jdbc.support.incrementer.MySQLMaxValueIncrementer;
./audit-fineract-20260816_101006/REPORT.md:1913:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./audit-fineract-20260816_101006/REPORT.md:1914:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:46:     * HSQL, MySQL, SQL Server and Sybase), and should be fine for use with Spring Batch meta data as long as the
./audit-fineract-20260816_101006/REPORT.md:1915:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:59:        if (databaseType == MYSQL || databaseType == MARIADB) {
./audit-fineract-20260816_101006/REPORT.md:1916:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:60:            MySQLMaxValueIncrementer mySQLMaxValueIncrementer = new MySQLMaxValueIncrementer(dataSource, incrementerName,
./audit-fineract-20260816_101006/REPORT.md:1917:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:62:            mySQLMaxValueIncrementer.setUseNewConnection(true);
./audit-fineract-20260816_101006/REPORT.md:1918:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:63:            return mySQLMaxValueIncrementer;
./audit-fineract-20260816_101006/REPORT.md:1919:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/domain/JobExecutionRepository.java:192:            } else if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1920:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/aggregationjob/JournalEntryAggregationJobReader.java:85:        String aggregateFunction = databaseTypeResolver.isMySQL()
./audit-fineract-20260816_101006/REPORT.md:1921:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:59:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1922:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/updatenpa/UpdateNpaTasklet.java:77:        if (databaseTypeResolver.isMySQL()) {
./audit-fineract-20260816_101006/REPORT.md:1923:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:30:    public static final String MYSQL_DATE_FORMAT = "yyyy-MM-dd";
./audit-fineract-20260816_101006/REPORT.md:1924:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:33:     * get the current date as string using the mysql date format yyyy-MM-dd
./audit-fineract-20260816_101006/REPORT.md:1925:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:40:     * get the yesterday's date as string using the mysql date format yyyy-MM-dd
./audit-fineract-20260816_101006/REPORT.md:1926:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/reportmailingjob/util/ReportMailingJobDateUtil.java:47:     * get the tomorrow's date as string using the mysql date format yyyy-MM-dd
./audit-fineract-20260816_101006/REPORT.md:1927:./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./audit-fineract-20260816_101006/REPORT.md:1928:./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:403:                || containsDuplicateShortnameErrorForMySQL(realCause)) {
./audit-fineract-20260816_101006/REPORT.md:1929:./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:422:    private static boolean containsDuplicateShortnameErrorForMySQL(Throwable realCause) {
./audit-fineract-20260816_101006/REPORT.md:1969:./fineract-provider/src/main/resources/application.properties:493:# https://github.com/brettwooldridge/HikariCP/wiki/JDBC-Logging#mysql-connectorj
./audit-fineract-20260816_101006/REPORT.md:1970:./fineract-provider/src/main/resources/application.properties:494:# TODO FINERACT-890: <prop key="logger">com.mysql.cj.log.Slf4JLogger</prop>
./audit-fineract-20260816_101006/REPORT.md:1973:./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:25:    <property name="current_date" value="CURDATE()" context="mysql"/>
./audit-fineract-20260816_101006/REPORT.md:1974:./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:28:    <property name="uuid" value="uuid()" context="mysql"/>
./audit-fineract-20260816_101006/REPORT.md:1975:./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0001_initial_schema.xml:42:            <column defaultValue="mysql" name="schema_password" type="VARCHAR(100)">
./audit-fineract-20260816_101006/REPORT.md:1976:./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml:38:        <sql dbms="mysql,mariadb">
./audit-fineract-20260816_101006/REPORT.md:1977:./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0011_standardize_character_set_and_collation.xml:26:        <sql dbms="mysql,mariadb">ALTER DATABASE CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;</sql>
./audit-fineract-20260816_101006/REPORT.md:1978:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8837:    <changeSet author="fineract" id="883-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1979:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml:8843:    <changeSet author="fineract" id="884-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1980:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12014:    <changeSet author="fineract" id="40-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1981:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml:12481:    <changeSet author="fineract" id="41-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1982:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml:28:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1983:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:24:    <changeSet author="fineract" id="1-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1984:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:247:    <changeSet id="2" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1985:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml:47:    <changeSet author="fineract" id="4" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1986:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:26:    <changeSet author="fineract" id="1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1987:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:58:    <changeSet author="fineract" id="4" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1988:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:91:    <changeSet author="fineract" id="7" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1989:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:117:    <changeSet id="11" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1990:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml:107:    <changeSet author="fineract" id="1-mysql" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1991:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:26:    <changeSet id="client-4" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1992:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:45:    <changeSet id="loan-7" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1993:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:64:    <changeSet id="loan-transaction-13" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1994:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:83:    <changeSet author="fineract" id="client-transaction-1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1995:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:122:    <changeSet id="client-transaction-5" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1996:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:144:    <changeSet author="fineract" id="floating-rate-1" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1997:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:170:    <changeSet id="floating-rate-4" author="fineract" context="mysql">
./audit-fineract-20260816_101006/REPORT.md:1998:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:193:    <changeSet author="fineract" id="floating-rate-period-1" context="mysql">

================================================================
## POSTGRES CONFIGURATION
================================================================
./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./.github/workflows/build-docker.yml:23:          - db_type: postgresql
./.github/workflows/build-docker.yml:24:            compose_file: docker-compose-postgresql.yml
./.github/workflows/build-e2e-tests.yml:28:      COMPOSE_FILE: docker-compose-postgresql-test-activemq.yml
./.github/workflows/build-postgresql.yml:1:name: Fineract Docker & Unit- & Integration tests - PostgreSQL
./.github/workflows/build-postgresql.yml:14:    name: PostgreSQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./.github/workflows/build-postgresql.yml:29:      COMPOSE_FILE: docker-compose-postgresql-test.yml
./.github/workflows/build-postgresql.yml:30:      DOCKER_LOG_DIR: ci-logs/postgresql-shard-${{ matrix.shard_index }}
./.github/workflows/build-postgresql.yml:115:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./.github/workflows/build-postgresql.yml:119:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./.github/workflows/build-postgresql.yml:206:          name: test-results-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/build-postgresql.yml:232:          name: server-logs-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./.github/workflows/full-build-ci.yml:82:  run-integrations-tests-on-postgresql:
./.github/workflows/full-build-ci.yml:84:    uses: ./.github/workflows/build-postgresql.yml
./.github/workflows/full-build-ci.yml:106:  run-liquibase-only-on-postgresql:
./.github/workflows/full-build-ci.yml:108:    uses: ./.github/workflows/liquibase-only-postgresql.yml
./.github/workflows/full-build-ci.yml:158:  run-integration-tests-sequentially-on-postgresql:
./.github/workflows/full-build-ci.yml:160:    uses: ./.github/workflows/run-integration-test-sequentially-postgresql.yml
./.github/workflows/liquibase-only-postgresql.yml:1:name: Fineract Liquibase Only mode - PostgreSQL
./.github/workflows/liquibase-only-postgresql.yml:18:      postgresql:
./.github/workflows/liquibase-only-postgresql.yml:19:        image: postgres:18.3
./.github/workflows/liquibase-only-postgresql.yml:23:          POSTGRES_USER: root
./.github/workflows/liquibase-only-postgresql.yml:24:          POSTGRES_PASSWORD: postgres
./.github/workflows/liquibase-only-postgresql.yml:25:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./.github/workflows/liquibase-only-postgresql.yml:69:      - name: Verify PostgreSQL connection
./.github/workflows/liquibase-only-postgresql.yml:71:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./.github/workflows/regression-safety-db-changes.yml:77:      postgresql:
./.github/workflows/regression-safety-db-changes.yml:78:        image: postgres:18.3
./.github/workflows/regression-safety-db-changes.yml:82:          POSTGRES_USER: root
./.github/workflows/regression-safety-db-changes.yml:83:          POSTGRES_PASSWORD: postgres
./.github/workflows/regression-safety-db-changes.yml:85:          --health-cmd="pg_isready -q -d postgres -U root"
./.github/workflows/regression-safety-db-changes.yml:92:      DB_PASSWORD: postgres
./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./.github/workflows/regression-safety-db-changes.yml:109:        --spring.datasource.hikari.password=postgres
./.github/workflows/regression-safety-db-changes.yml:113:        --fineract.tenant.password=postgres
./.github/workflows/regression-safety-db-changes.yml:163:      - name: Wait for PostgreSQL
./.github/workflows/regression-safety-db-changes.yml:166:            echo "Waiting for postgres..."
./.github/workflows/regression-safety-db-changes.yml:238:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:249:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/regression-safety-db-changes.yml:264:          --spring.datasource.hikari.password=postgres \
./.github/workflows/regression-safety-db-changes.yml:268:          --fineract.tenant.password=postgres" || {
./.github/workflows/regression-safety-db-changes.yml:333:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/regression-safety-db-changes.yml:343:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./.github/workflows/run-integration-test-sequentially-postgresql.yml:1:name: Fineract Cargo & Unit- & Integration tests - Sequential Execution - PostgreSQL
./.github/workflows/run-integration-test-sequentially-postgresql.yml:26:      postgresql:
./.github/workflows/run-integration-test-sequentially-postgresql.yml:27:        image: postgres:18.3
./.github/workflows/run-integration-test-sequentially-postgresql.yml:31:          POSTGRES_USER: root
./.github/workflows/run-integration-test-sequentially-postgresql.yml:32:          POSTGRES_PASSWORD: postgres
./.github/workflows/run-integration-test-sequentially-postgresql.yml:33:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./.github/workflows/run-integration-test-sequentially-postgresql.yml:79:      - name: Verify PostgreSQL connection
./.github/workflows/run-integration-test-sequentially-postgresql.yml:81:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./.github/workflows/run-integration-test-sequentially-postgresql.yml:110:          ./gradlew --no-daemon --console=plain test -x :twofactor-tests:test -x :oauth2-test:test -x :fineract-e2e-tests-runner:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/run-integration-test-sequentially-postgresql.yml:111:          ./gradlew --no-daemon --console=plain :twofactor-tests:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/run-integration-test-sequentially-postgresql.yml:112:          ./gradlew --no-daemon --console=plain :oauth2-tests:test -PdbType=postgresql -x buildJavaSdk
./.github/workflows/smoke-messaging.yml:22:            compose_file: docker-compose-postgresql-activemq.yml
./.github/workflows/smoke-messaging.yml:24:            compose_file: docker-compose-postgresql-kafka.yml
./.github/workflows/verify-liquibase-backward-compatibility.yml:19:      postgresql:
./.github/workflows/verify-liquibase-backward-compatibility.yml:20:        image: postgres:18.3
./.github/workflows/verify-liquibase-backward-compatibility.yml:24:          POSTGRES_USER: root
./.github/workflows/verify-liquibase-backward-compatibility.yml:25:          POSTGRES_PASSWORD: postgres
./.github/workflows/verify-liquibase-backward-compatibility.yml:27:          --health-cmd="pg_isready -q -d postgres -U root"
./.github/workflows/verify-liquibase-backward-compatibility.yml:34:      DB_PASSWORD: postgres
./.github/workflows/verify-liquibase-backward-compatibility.yml:80:      - name: Wait for PostgreSQL
./.github/workflows/verify-liquibase-backward-compatibility.yml:83:            echo "Waiting for postgres..."
./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:121:          --spring.datasource.hikari.password=postgres \
./.github/workflows/verify-liquibase-backward-compatibility.yml:125:          --fineract.tenant.password=postgres" &
./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./.github/workflows/verify-liquibase-backward-compatibility.yml:170:          --spring.datasource.hikari.password=postgres \
./.github/workflows/verify-liquibase-backward-compatibility.yml:174:          --fineract.tenant.password=postgres" &
./CONTRIBUTING.md:125:  -x :oauth2-tests:test :fineract-e2e-tests-runner:test -PdbType=postgresql
./CONTRIBUTING.md:127:in `.github/workflows/build-postgresql.yml` often take an hour or longer to complete.
./README.md:4:[![Build](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml/badge.svg?branch=develop)](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml)
./README.md:61:- PostgreSQL running locally, listening on port 5432 with proper permissions (see [below](#database-and-tables) for how to run PostgreSQL in Docker)
./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./README.md:314:JMS based messaging is disabled by default. In `docker-compose-postgresql-activemq.yml` an example is shown, where ActiveMQ is enabled. In that configuration one Spring Batch Manager instance and two Spring Batch Worker instances are created.
./README.md:327:Kafka support is also disabled by default. In `docker-compose-postgresql-kafka.yml` an example is shown, where self-hosted Kafka is enabled for both External Events and Spring Batch Remote Job execution.
./README.md:330:An example MSK setup can be found in `docker-compose-postgresql-kafka-msk.yml`.
./README.md:341:# start postgresql in background
./README.md:342:docker run --name postgres -p 5432:5432 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=postgres -u nobody:nogroup -d postgres:18.3
./README.md:344:docker rm -f postgres
./README.md:347:Similarly, for one of the [deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL) database backends:
./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./README.md:375:* ... then PostgreSQL saves the LocalDateTime as is: 2022-08-11 17:15
./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./SECURITY.md:77:                                                          [Database (PostgreSQL)]
./SECURITY.md:95:- **Database**: PostgreSQL recommended.
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:214:        dependency 'org.liquibase.ext:liquibase-postgresql:4.33.0'
./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./config/docker/compose/postgresql.yml:22:  postgresql:
./config/docker/compose/postgresql.yml:23:    image: postgres:18.3
./config/docker/compose/postgresql.yml:25:      - ${PWD}/config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:/docker-entrypoint-initdb.d/01-init.sh:Z,ro
./config/docker/compose/postgresql.yml:28:      - ${PWD}/config/docker/env/postgresql.env
./config/docker/compose/postgresql.yml:30:      test: [ "CMD", "pg_isready", "-q", "-d", "postgres", "-U", "root" ]
./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./config/docker/env/postgresql.env:20:POSTGRES_USER=root
./config/docker/env/postgresql.env:21:POSTGRES_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./config/docker/env/postgresql.env:22:FINERACT_DB_USER=postgres
./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:22:export PGPASSWORD=$POSTGRES_PASSWORD;
./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:23:psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./docker-compose-custom.yml:23:      file: ./config/docker/compose/postgresql.yml
./docker-compose-custom.yml:24:      service: postgresql
./docker-compose-custom.yml:39:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-development.yml:60:      file: ./config/docker/compose/postgresql.yml
./docker-compose-development.yml:61:      service: postgresql
./docker-compose-development.yml:83:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-activemq.yml:30:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-activemq.yml:31:      service: postgresql
./docker-compose-postgresql-activemq.yml:45:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-activemq.yml:63:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka-msk.yml:25:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-kafka-msk.yml:26:      service: postgresql
./docker-compose-postgresql-kafka-msk.yml:40:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka-msk.yml:59:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka.yml:31:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-kafka.yml:32:      service: postgresql
./docker-compose-postgresql-kafka.yml:48:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-kafka.yml:66:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-test-activemq.yml:30:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-test-activemq.yml:31:      service: postgresql
./docker-compose-postgresql-test-activemq.yml:45:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql-test.yml:22:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql-test.yml:23:      service: postgresql
./docker-compose-postgresql-test.yml:67:      - ./config/docker/env/fineract-postgresql.env
./docker-compose-postgresql.yml:26:      file: ./config/docker/compose/postgresql.yml
./docker-compose-postgresql.yml:27:      service: postgresql
./docker-compose-postgresql.yml:41:      - ./config/docker/env/fineract-postgresql.env
./fineract-cob/src/main/java/org/apache/fineract/cob/domain/AbstractLockingService.java:68:        // Uses DatabaseSpecificSQLGenerator.in() to emit ANY(?) on PostgreSQL instead of IN($1,...$N),
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:102:    void findLockIdsByLoanIdInOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:103:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:118:    void findLockIdsByLoanIdInAndLockOwnerOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-cob/src/test/java/org/apache/fineract/cob/domain/AbstractLockingServiceTest.java:119:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-command-jdbc/dependencies.gradle:34:            'org.postgresql:postgresql',
./fineract-command-jdbc/dependencies.gradle:60:            'org.testcontainers:postgresql',
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml:25:    <changeSet author="fineract" id="command-00001" context="postgresql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:34:    <changeSet author="fineract" id="command-00003" context="postgresql">
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./fineract-command-test/dependencies.gradle:37:            'org.postgresql:postgresql',
./fineract-command-test/dependencies.gradle:55:            'org.testcontainers:postgresql',
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:31:import org.testcontainers.containers.PostgreSQLContainer;
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:43:    protected static final PostgreSQLContainer<?> POSTGRES_CONTAINER = new PostgreSQLContainer<>(DockerImageName.parse("postgres:18.3"))
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:57:        postgres(registry);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:67:    protected static void postgres(DynamicPropertyRegistry registry) {
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:68:        POSTGRES_CONTAINER.start();
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:70:        registry.add("spring.datasource.driver-class-name", POSTGRES_CONTAINER::getDriverClassName);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:71:        registry.add("spring.datasource.username", POSTGRES_CONTAINER::getUsername);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:72:        registry.add("spring.datasource.password", POSTGRES_CONTAINER::getPassword);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:73:        registry.add("spring.datasource.url", POSTGRES_CONTAINER::getJdbcUrl);
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:74:        registry.add("spring.datasource.platform", () -> "postgresql");
./fineract-command-test/src/main/java/org/apache/fineract/command/test/CommandBaseTest.java:75:        registry.add("spring.liquibase.contexts", () -> "postgresql");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:128:        if ("org.postgresql.Driver".equals(driver)) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:129:            return "jdbc:postgresql";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/persistence/DatabaseSelectingPersistenceUnitPostProcessor.java:32:            DatabaseType.POSTGRESQL, TargetDatabase.PostgreSQL);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:57:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:70:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:85:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:117:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:127:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:137:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:147:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:157:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:167:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:178:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:188:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:198:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:268:        if (dialect.isPostgres()) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:282:            case POSTGRESQL -> (Long) keyHolder.getKeys().get("id");
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:297:            case POSTGRESQL -> " " + dateColumn + "+1";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:306:     * For PostgreSQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:309:     * <li>This avoids the PostgreSQL limit of 65,535 bind parameters, since all IDs are passed as one array
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:326:            case POSTGRESQL -> column + " = ANY (?)";
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:337:     * For PostgreSQL:
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:352:     *             if PostgreSQL array creation fails due to a {@link java.sql.SQLException}
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGenerator.java:356:            case POSTGRESQL -> {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:24:    POSTGRESQL, //
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:31:    public boolean isPostgres() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseType.java:32:        return this == POSTGRESQL;
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:33:            DatabaseType.POSTGRESQL);
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:60:    public boolean isPostgreSQL() {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:61:        return DatabaseType.POSTGRESQL == currentDatabaseType.get();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:80:    // precision for TIME, TIMESTAMP (postgres) and INTERVAL specifies the number of fractional digits retained in the
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:108:    // /* *** POSTGRES *** */
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:30:public class PostgreSQLQueryService implements DatabaseQueryService {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:35:    public PostgreSQLQueryService(DatabaseTypeResolver databaseTypeResolver) {
./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/PostgreSQLQueryService.java:41:        return databaseTypeResolver.isPostgreSQL();
./fineract-core/src/main/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImpl.java:38:    // Uses DatabaseSpecificSQLGenerator.in() to emit ANY(?) on PostgreSQL instead of IN($1,...$N),
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGeneratorTest.java:72:    public void testInParametersForOnPostgresReleasesConnectionAfterArrayCreation() throws SQLException {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/core/service/database/DatabaseSpecificSQLGeneratorTest.java:73:        Mockito.when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:85:    void markEventsSentOnPostgresUsesAnyClauseWithArrayBindParameter() throws SQLException {
./fineract-core/src/test/java/org/apache/fineract/infrastructure/event/external/repository/CustomExternalEventRepositoryImplTest.java:86:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-core/src/test/java/org/apache/fineract/infrastructure/security/utils/EncryptionUtilTest.java:32:        String data = "postgres";
./fineract-core/src/test/java/org/apache/fineract/infrastructure/security/utils/EncryptionUtilTest.java:50:        assertThat(result).isEqualTo("postgres");
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:7:Fineract officially supports PostgreSQL.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:24:|`org.postgresql.Driver`
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:25:|PostgreSQL
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:73:After 1.6.x, PostgreSQL support was added to the platform hence there was a need to make the data-access layer and the schema migration as database independent as possible. Because of that, from Fineract 1.7.0, Flyway is not used anymore but Liquibase is.
./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:80:* `postgresql` - only set when the database is a PostgreSQL database
./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./fineract-doc/src/docs/en/chapters/architecture/technology.adoc:12:* PostgreSQL
./fineract-doc/src/docs/en/chapters/development/index.adoc:4:* PostgreSQL >= 18.0 (https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[support for other backend databases is deprecated])
./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:93:# assumes reachable, healthy postgresql with default username, password, and port
./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:107:# assumes reachable, healthy postgresql with default username, password, and port
./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./fineract-doc/src/docs/en/diagrams/command-architecture-level-2-store.puml:17:ContainerDb_Ext(pgDb, "Database", "PostgreSQL")
./fineract-e2e-tests-core/build.gradle:105:    testImplementation 'org.postgresql:postgresql'
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:50:fineract-test.db.protocol=${TESTDB_PROTOCOL:jdbc:postgresql}
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:54:fineract-test.db.username=${TESTDB_USERNAME:postgres}
./fineract-e2e-tests-runner/build.gradle:75:    testImplementation 'org.postgresql:postgresql'
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:27:  <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:93:  <changeSet author="fineract" id="3" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml:174:  <changeSet author="fineract" id="5" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:27:  <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml:36:  <changeSet author="fineract" id="2" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml:27:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:45:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml:109:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml:30:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:38:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:49:    <changeSet author="fineract" id="3" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml:60:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0017_add_external_asset_owner_loan_product_attr_index.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0018_add_external_asset_owner_transfer_outstanding_interest_strategy.xml:27:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:231:    <!-- Create m_loan_originator table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:232:    <changeSet id="loan-origination-011" author="fineract" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:341:    <!-- Create m_loan_originator_mapping table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml:342:    <changeSet id="loan-origination-015" author="fineract" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0004_add_global_config_originator_creation.xml:26:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:58:    <!-- Create m_wc_loan_originator_mapping table - PostgreSQL -->
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml:59:    <changeSet id="wc-loan-origination-002" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:31:    <changeSet author="fineract" id="1001-1" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml:61:    <changeSet id="1001-4" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml:91:    <changeSet author="fineract" id="1002-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml:70:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml:58:    <changeSet id="3" author="fineract" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml:85:    <changeSet author="fineract" id="1016-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml:57:    <changeSet author="fineract" id="1021-2" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml:31:    <changeSet author="fineract" id="1029-3-postgresql" context="postgresql">
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml:55:    <changeSet id="2-postgresql" author="fineract" context="postgresql">
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml:64:    -4-pg" context="postgresql">
./fineract-provider/build.gradle:126:    // Spins up a real PostgreSQL for self-contained persistence tests (e.g. JpaJdbcSameTransactionVisibilityTest) that
./fineract-provider/build.gradle:128:    testImplementation 'org.testcontainers:postgresql:1.20.4'
./fineract-provider/build.gradle:187:project.ext.pgPassword='postgres'
./fineract-provider/build.gradle:198:    driver 'org.postgresql:postgresql'
./fineract-provider/build.gradle:210:            it.moduleVersion.id.group != 'org.postgresql'
./fineract-provider/build.gradle:239:    description = "Creates the PostgreSQL Database. Needs database name to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:241:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:247:    description = "Drops the specified PostgreSQL database. The database name has to be passed (like: -PdbName=someDBname)"
./fineract-provider/build.gradle:249:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./fineract-provider/build.gradle:351:        implementation 'org.postgresql:postgresql'
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:31:            "postgresql");
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/TenantDatabaseStateVerifier.java:48:        return !dbQueryService.isTablePresent(dataSource, databaseTypeResolver.isPostgreSQL() ? tableName.toLowerCase() : tableName);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableUtil.java:273:     * Supported grammar: a single column name, optionally double-quoted (Postgres/ANSI) or backtick-quoted
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:237:                } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/ScheduledJobRunnerConfig.java:61:        // causes serialization failures/contention (notably on PostgreSQL). Protection against duplicate job launches
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:23:import static org.springframework.batch.support.DatabaseType.POSTGRES;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:33:import org.springframework.jdbc.support.incrementer.PostgresSequenceMaxValueIncrementer;
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:64:        } else if (databaseType == POSTGRES) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:65:            return new PostgresSequenceMaxValueIncrementer(dataSource, incrementerName);
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/domain/JobExecutionRepository.java:160:            if (databaseTypeResolver.isPostgreSQL()) {
./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/service/SchedularWritePlatformServiceJpaRepositoryImpl.java:140:    // serialization failure (e.g. Postgres 40001 under the pool's REPEATABLE_READ default) recover:
./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:402:        } else if (realCause.getMessage().contains("'unq_short_name'") || containsDuplicateShortnameErrorForPostgreSQL(realCause)
./fineract-provider/src/main/java/org/apache/fineract/portfolio/loanproduct/service/LoanProductWritePlatformServiceJpaRepositoryImpl.java:418:    private static boolean containsDuplicateShortnameErrorForPostgreSQL(Throwable realCause) {
./fineract-provider/src/main/resources/application.properties:58:fineract.tenant.password=${FINERACT_DEFAULT_TENANTDB_PWD:postgres}
./fineract-provider/src/main/resources/application.properties:471:spring.datasource.hikari.driverClassName=${FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME:org.postgresql.Driver}
./fineract-provider/src/main/resources/application.properties:472:spring.datasource.hikari.jdbcUrl=${FINERACT_HIKARI_JDBC_URL:jdbc:postgresql://localhost:5432/fineract_tenants}
./fineract-provider/src/main/resources/application.properties:474:spring.datasource.hikari.password=${FINERACT_HIKARI_PASSWORD:postgres}
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:26:    <property name="current_date" value="CURRENT_DATE" context="postgresql"/>
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml:29:    <property name="uuid" value="uuid_generate_v4()" context="postgresql"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/changelog-tenant-store.xml:25:     <include file="parts/0003_reset_postgresql_sequences.xml" relativeToChangelogFile="true"/>
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0003_reset_postgresql_sequences.xml:25:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml:29:        <sql dbms="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/changelog-tenant.xml:25:    <include file="parts/0003_postgresql_specific_initial_data.xml" relativeToChangelogFile="true"/>
./fineract-provider/src/main/resources/db/changelog/tenant/changelog-tenant.xml:248:    <include file="parts/0227_postgresql_client_and_loan_trends_reports.xml" relativeToChangelogFile="true" />
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:25:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:477:    <changeSet author="fineract" id="2-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1392:    <changeSet author="fineract" id="3-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1434:    <changeSet author="fineract" id="883-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml:1440:    <changeSet author="fineract" id="884-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:31:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:37:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:43:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml:49:    <changeSet author="fineract" id="5" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml:136:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml:37:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:34:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:97:    <changeSet author="fineract" id="8" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml:129:    <changeSet id="12" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml:23:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:35:    <changeSet id="client-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:54:    <changeSet id="loan-7" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:73:    <changeSet id="loan-transaction-13" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:91:    <changeSet author="fineract" id="client-transaction-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:131:    <changeSet id="client-transaction-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:150:    <changeSet author="fineract" id="floating-rate-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:179:    <changeSet id="floating-rate-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:199:    <changeSet author="fineract" id="floating-rate-period-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml:228:    <changeSet id="floating-rate-period-4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:32:    <changeSet author="fineract" id="journal-entry-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml:64:    <changeSet id="journal-entry-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0029_add_delinquency_buckets.xml:135:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:31:    <changeSet author="fineract" id="business_date-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml:63:    <changeSet id="business_date-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:31:    <changeSet author="fineract" id="client_identifier-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml:63:    <changeSet id="client_identifier-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:31:    <changeSet author="fineract" id="loan_repayment_schedule-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:63:    <changeSet id="loan_repayment_schedule-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:83:    <changeSet author="fineract" id="loan_repayment_schedule_history-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml:96:    <changeSet id="loan_repayment_schedule_history-2" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:31:    <changeSet author="fineract" id="note-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml:63:    <changeSet id="note-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:31:    <changeSet author="fineract" id="calendar-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml:63:    <changeSet id="calendar-5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:31:    <changeSet author="fineract" id="portfolio_command_source-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml:46:    <changeSet id="portfolio_command_source-3" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0045_external_event_table_data_binary.xml:36:    <changeSet author="fineract" id="2-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0048_rework_loan_account_locks.xml:41:    <changeSet author="fineract" id="10" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0052_loan_transaction_chargeback.xml:56:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0053_add_external_events_purge_job.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml:48:    <changeSet author="fineract" id="3" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0067_add_configurations_for_repayment_due_business_steps.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:28:   <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0073_add_result_status_code_to_command_source.xml:26:    <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0075_add_processed_commands_purge_job.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0078_add_configuration_cob_bulk_event.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0081_add_configuration_event_producer_batch_size.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:113:    <changeSet author="fineract" id="29" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:125:    <changeSet author="fineract" id="10" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:137:    <changeSet author="fineract" id="11" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:149:    <changeSet author="fineract" id="12" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:162:    <changeSet author="fineract" id="13" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml:176:    <changeSet author="fineract" id="14" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0096_modify_created_and_sent_at_date_external_events.xml:30:    <changeSet author="fineract" id="2-postgres" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0103_modify_parameter_json_column_custom_job_parameters.xml:30:    <changeSet author="fineract" id="1-postgresql" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0107_add_configuration_charges_accrual_date.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:49:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml:68:            org/springframework/batch/core/migration/5.0/migration-postgresql.sql
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:36:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml:47:    <changeSet author="fineract" id="3" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0116_add_configuration_asset_externalization_of_non_active_loans.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:74:    <changeSet id="2" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:111:    <changeSet id="3" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:129:    <changeSet id="4" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:147:    <changeSet id="5" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:165:    <changeSet id="6" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:183:    <changeSet id="7" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml:201:    <changeSet id="8" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0132_add_configuration_loan_next_repayment_date_calculation.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0136_loan_reaging_parameters.xml:57:    <changeSet id="2-postgresql" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0146_add_final_constraints.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0147_enable_payment_hub_integration.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:39:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml:75:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0155_add_configuration_enable_immediate_charge_accrual_post_maturity.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0157_create_index_m_loan_transaction_relation.xml:27:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0157_create_index_m_loan_transaction_relation.xml:37:    <changeSet author="fineract" id="2" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:25:    <changeSet id="1" author="fineract" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml:104:    <changeSet author="fineract" id="5" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0162_add_additional_audit_fields_to_term_variations.xml:66:    <changeSet author="fineract" id="4" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0167_create_m_calendar_instance_index.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml:105:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0177_acc_journal_entry_index.xml:25:    <changeSet author="fineract" id="1" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml:105:    <changeSet author="fineract" id="4" runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0192_create_loan_approved_amount_history.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:107:    <changeSet id="4" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:127:    <changeSet id="6" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml:147:    <changeSet id="8" author="fineract" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:25:    <changeSet id="1" author="fineract"  context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:74:    <changeSet id="2" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:84:    <changeSet id="3" author="fineract"  context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:206:    <changeSet id="4" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:216:    <changeSet id="5" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:246:    <changeSet id="11" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:266:    <changeSet id="13" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:286:    <changeSet id="15" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:306:    <changeSet id="17" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml:326:    <changeSet id="19" author="fineract"  runInTransaction="false" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0204_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_buybacks.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0206_transaction_summary_with_asset_owner_classification_name_bug_fix.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0209_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_asset_sales.xml:25:    <changeSet author="fineract" id="1-pg" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0213_transaction_summary_adding_originators.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0214_trial_balance_summary_adding_originators.xml:232:    <changeSet author="fineract" id="1771416510620-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0215_transaction_summary_reports_add_buydown_fee_types.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0219_remove_self_service_feature.xml:45:    <changeSet author="fineract" id="984" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0220_add_login_retry_configuration.xml:24:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0221_transaction_summary_reports_fix_after_originator_details.xml:25:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0222_transaction_summary_reports_fix_after_originator_details.xml:25:    <changeSet author="fineract" id="1771414884610-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0223_trial_balance_summary_rename_originators_column.xml:232:    <changeSet author="fineract" id="1771416510620-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0224_add_allow_cash_and_non_cash_accrual_config.xml:24:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0226_trial_balance_summary_fix_originator_join_conditions.xml:237:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:26:    <changeSet author="fineract" id="postgresql-client-trends-by-week" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:37:    <changeSet author="fineract" id="postgresql-client-trends-by-month" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:49:    <changeSet author="fineract" id="postgresql-loan-trends-by-week" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml:62:    <changeSet author="fineract" id="postgresql-loan-trends-by-month" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0229_trial_balance_summary_fix_empty_space.xml:237:    <changeSet author="fineract" id="2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0230_add_forgot_password.xml:33:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0233_backfill_repayment_start_date_type_on_loan.xml:64:    <changeSet author="fineract" id="0233-step-2-backfill-repayment-start-date-type" context="postgresql" runInTransaction="false">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0235_transaction_summary_reports_buydown_fee_allocation.xml:25:    <changeSet author="fineract" id="0235-buydown-fee-allocation-asset-owner" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0236_transaction_summary_reports_fix_for_cap_income_amortization_duplicates.xml:25:    <changeSet author="fineract" id="0236-fix-cap-income-amortization-duplicates" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0237_trial_balance_summary_report_update_originator_inline_join.xml:236:    <changeSet author="fineract" id="0237-2" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0238_transaction_summary_report_update_originator_inline_join.xml:25:    <changeSet author="fineract" id="0238-1" context="postgresql">
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_update_m_tellers_unique_key.xml:32:    <changeSet author="fineract" id="1" context="postgresql">
./fineract-provider/src/test/java/org/apache/fineract/TestConfiguration.java:129:        given(mock.databaseType()).willReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/java/org/apache/fineract/TestConfiguration.java:130:        given(mock.isPostgreSQL()).willReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:84:    void testRetrieveAllSentWithPostgres() {
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:88:        // Simulate Postgres environment
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:90:        when(databaseTypeResolver.isPostgreSQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:100:        // Verify Postgres specific syntax (LIMIT 5)
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:101:        assertTrue(executedSql.contains("LIMIT 5 OFFSET 0"), "SQL should contain Postgres LIMIT clause: " + executedSql);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:68:    public static final String MASTER_DB_JDBC_URL = "jdbc:postgresql://" + MASTER_DB_SERVER + ":" + MASTER_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:77:    public static final String READONLY_DB_JDBC_URL = "jdbc:postgresql://" + READONLY_DB_SERVER + ":" + READONLY_DB_SERVER_PORT + "/"
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:86:    public static final String MASTER_DB_DRIVER_CLASS_NAME = "org.postgresql.Driver";
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:133:        given(databaseMetaData.getURL()).willReturn("jdbc:postgresql://localhost:5432/fineract_tenants");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:45:import org.testcontainers.containers.PostgreSQLContainer;
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:52: * flushed-but-not-yet-committed writes. It runs against a real PostgreSQL (via Testcontainers) with a real EclipseLink
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:68: * <li>comparing {@code pg_backend_pid()} (unique per PostgreSQL backend/connection) obtained via the EntityManager vs
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:82:    private static final PostgreSQLContainer<?> POSTGRES = new PostgreSQLContainer<>("postgres:16-alpine");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:104:        // physical PostgreSQL backend: JpaTransactionManager exposes EclipseLink's connection to plain JDBC even
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:108:                JdbcTemplate must run on the same physical PostgreSQL backend as EclipseLink,
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:223:        dataSource.setDriverClassName("org.postgresql.Driver");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:224:        dataSource.setJdbcUrl(POSTGRES.getJdbcUrl());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:225:        dataSource.setUsername(POSTGRES.getUsername());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:226:        dataSource.setPassword(POSTGRES.getPassword());
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:236:        // drop-and-create keeps each test run isolated even though they share the same PostgreSQL database.
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:239:        properties.put("eclipselink.target-database", "org.eclipse.persistence.platform.database.PostgreSQLPlatform");
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:104:        when(databaseTypeResolver.isPostgreSQL()).thenReturn(true);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:105:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableReadServiceImplTest.java:142:        when(databaseTypeResolver.databaseType()).thenReturn(DatabaseType.POSTGRESQL);
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:67:      | ["pg_client_encoding()=pg_client_encoding()" ,"POSTGRESQL"]              | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:68:      | ["get_current_ts_config()=get_current_ts_config()" ,"POSTGRESQL"]        | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:69:      | ["quote_literal(42.5)=quote_literal(42.5)" ,"POSTGRESQL"]                | 39    | SQL validation error: invalid SQL statement (detected 'inject-timing' pattern)        |
./fineract-provider/src/test/resources/features/infrastructure/infrastructure.security.utils.sqlvalidator.feature:70:      | ["current_database()=current_database()" ,"POSTGRESQL"]                  | 39    | SQL validation error: invalid SQL statement (detected 'detect-backend' pattern)       |
./fineract-report/src/main/java/org/apache/fineract/infrastructure/report/service/ReportParameterTypeResolverImpl.java:48:        return databaseTypeResolver.isPostgreSQL() ? "\"" + columnName + "\"" : columnName;
./fineract-security/dependencies.gradle:28:    // PostgreSQL driver for SQL injection prevention utilities
./fineract-security/dependencies.gradle:29:    implementation 'org.postgresql:postgresql'
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:26:import org.postgresql.core.Utils;
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:46:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:140:        } else if (databaseTypeResolver.isPostgreSQL()) {
./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:141:            // PostgreSQL uses double quotes for identifier quoting
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:154:    <!-- Add UTC datetime columns for audit fields (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml:155:    <changeSet author="fineract" id="wclp-0001-4-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:61:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml:62:    <changeSet author="fineract" id="wcl-0002-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:128:    <!-- Add UTC datetime columns for m_wc_loan_balance (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:129:    <changeSet author="fineract" id="wcl-0005-1-balance-utc-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:202:    <!-- Add UTC datetime columns for audit on payment allocation rule (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:203:    <changeSet author="fineract" id="wcl-0005-3-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:262:    <!-- Add UTC datetime columns for m_wc_loan_note (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml:263:    <changeSet author="fineract" id="wcl-0005-5-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0008_delinquency_for_working_capital_loans.xml:88:    <changeSet author="fineract" id="create-m-delinquency-payment-rule-table-4" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0009_wc_loan_amortization_model.xml:73:    <changeSet author="fineract" id="wcl-0008-4-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:87:    <changeSet author="fineract" id="wcl-0008-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml:223:    <changeSet author="fineract" id="wcl-0008-11-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:95:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml:96:    <changeSet author="fineract" id="wcl-0014-3-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:70:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml:71:    <changeSet author="fineract" id="wcl-0015-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:98:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml:99:    <changeSet author="fineract" id="1774944419953-1" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:81:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml:82:    <changeSet author="fineract" id="wcl-0025-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:80:    <changeSet id="wclp-0028-3-add-wc-delinquency-utc-columns-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:115:    <changeSet id="wclp-0028-3-2-sync-wc-delinquency-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml:173:    <changeSet id="wclp-0028-4-2-sync-wc-breach-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0029_drop_legacy_wc_configuration_tables.xml:46:    <changeSet id="wclp-0029-0-1-sync-wc-delinquency-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0029_drop_legacy_wc_configuration_tables.xml:105:    <changeSet id="wclp-0029-3-2-sync-wc-breach-configuration-sequence-postgresql" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0034_wc_loan_discount_transaction.xml:73:    <changeSet id="1776424461773-1" author="fineract" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0036_wc_loan_period_payment_rate_change.xml:75:    <changeSet author="fineract" id="wcl-0036-2-audit-columns-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0042_wc_loan_charge.xml:100:    <changeSet author="fineract" id="1779376044624-1" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:74:    <!-- Add UTC datetime columns for audit (PostgreSQL) -->
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml:75:    <changeSet author="fineract" id="wcl-0045-2-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0047_wc_loan_near_breach_action.xml:65:    <changeSet author="fineract" id="wcl-0045-2-audit-columns-pg" context="postgresql">
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0049_wc_loan_breach_reset.xml:71:    <changeSet author="fineract" id="wcl-0049-4-pg" context="postgresql">
./integration-tests/build.gradle:70:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./integration-tests/build.gradle:71:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./integration-tests/src/test/java/org/apache/fineract/integrationtests/MakercheckerTest.java:250:            // verify without maker checker, so transaction rollback in postgres doesn't break the test
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:385:     * UC6: Test database-specific escaping through API for PostgreSQL
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:388:    void uc6_testPostgreSQLEscapingThroughAPI() {
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:389:        log.info("Testing PostgreSQL escaping behavior through API");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:391:        // Test PostgreSQL-specific SQL injection patterns
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:404:            // If successful, the PostgreSQL special syntax was safely escaped
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:406:            log.info("PostgreSQL special characters and syntax safely escaped");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:410:                    "Should not get SQL syntax error for PostgreSQL escaping test. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:414:                    "Should not get PostgreSQL position error. Got: " + e.getMessage());
./integration-tests/src/test/java/org/apache/fineract/integrationtests/SqlInjectionReportingServiceIntegrationTest.java:416:            log.info("PostgreSQL escaping prevented SQL injection with validation error");
./integration-tests/src/test/java/org/apache/fineract/integrationtests/client/ClientAndLoanTrendsPostgresTest.java:30:public class ClientAndLoanTrendsPostgresTest extends IntegrationTest {
./oauth2-tests/build.gradle:66:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./oauth2-tests/build.gradle:67:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./renovate.json:39:    "matchPackageNames": ["org.liquibase:liquibase-core", "org.liquibase.ext:liquibase-postgresql"],
./twofactor-tests/build.gradle:63:                if ('postgresql'.equalsIgnoreCase(dbType)) {
./twofactor-tests/build.gradle:64:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./fix-fineract.sh:18:docker compose up -d fineract-db
./fix-fineract.sh:21:until docker compose exec fineract-db mariadb-admin ping -h localhost --silent 2>/dev/null; do
./docker-compose.yml.mariadb-backup:3:  fineract-db:
./docker-compose.yml.mariadb-backup:5:    container_name: fineract-db
./docker-compose.yml.mariadb-backup:25:      fineract-db:
./docker-compose.yml.mariadb-backup:30:      - FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./docker-compose.yml:2:  fineract-db:
./docker-compose.yml:3:    image: postgres:17
./docker-compose.yml:4:    container_name: fineract-db
./docker-compose.yml:6:      POSTGRES_USER: postgres
./docker-compose.yml:7:      POSTGRES_PASSWORD: postgres
./docker-compose.yml:8:      POSTGRES_DB: fineract_tenants
./docker-compose.yml:10:      - fineract_postgres_data:/var/lib/postgresql/data
./docker-compose.yml:14:      test: ["CMD-SHELL", "pg_isready -U postgres -d fineract_tenants"]
./docker-compose.yml:23:      fineract-db:
./docker-compose.yml:28:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./docker-compose.yml:30:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./docker-compose.yml:31:      FINERACT_DEFAULT_TENANTDB_PWD: postgres
./docker-compose.yml:34:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./docker-compose.yml:35:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./docker-compose.yml:38:  fineract_postgres_data:
./fineract-audit.sh:14:DB_CONTAINER="fineract-db"
./fineract-audit.sh:236:run docker volume inspect fineract_fineract_postgres_data
./fineract-audit.sh:268:run docker exec "$FINERACT_CONTAINER" getent hosts fineract-db
./fineract-audit.sh:273:    'command -v nc >/dev/null && nc -z -w 3 fineract-db 5432' \
./fineract-audit.sh:276:    echo "TCP fineract -> fineract-db:5432 = OK"
./fineract-audit.sh:283:        'cat /dev/tcp/fineract-db/5432 >/dev/null 2>&1'
./fineract-audit.sh:296:section "POSTGRES VERSION"
./fineract-audit.sh:299:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:305:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:311:    psql -U postgres -d postgres \
./fineract-audit.sh:317:    psql -U postgres -d postgres \
./fineract-audit.sh:323:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:329:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:339:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:350:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:361:section "POSTGRES CONNECTIONS"
./fineract-audit.sh:364:    psql -U postgres -d fineract_tenants \
./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./fineract-audit.sh:396:section "POSTGRES LOGS - LAST 500 LINES"
./fineract-audit.sh:400:section "POSTGRES AUTHENTICATION ERRORS"
./fineract-audit.sh:404:    'authentication|password|failed|FATAL|connection|root|postgres' \
./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./fineract-audit.sh:448:    'username.?[:=].?root|UID.?[:=].?root|USERNAME.?[:=].?root|root@|user.?root|postgres' \
./fineract-audit.sh:462:section "POSTGRES CONFIGURATION"
./fineract-audit.sh:468:    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
./fineract-audit.sh:553:docker image inspect postgres:17 \
./fineract-audit.sh:602:    echo "OK: fineract-db exists"
./fineract-audit.sh:604:    echo "CRITICAL: fineract-db container missing"
./fineract-audit.sh:610:if docker exec "$DB_CONTAINER" pg_isready -U postgres -d fineract_tenants >/dev/null 2>&1; then
./fineract-audit.sh:611:    echo "OK: PostgreSQL accepting connections"
./fineract-audit.sh:613:    echo "CRITICAL: PostgreSQL not accepting connections"
./fineract-audit.sh:619:if docker exec "$FINERACT_CONTAINER" getent hosts fineract-db >/dev/null 2>&1; then
./fineract-audit.sh:620:    echo "OK: fineract-db resolves from fineract"
./fineract-audit.sh:622:    echo "CRITICAL: fineract cannot resolve fineract-db"
./fineract-audit.sh:626:echo "[A4] Checking PostgreSQL driver configuration..."
./fineract-audit.sh:698:L4 = PostgreSQL availability
./fineract-audit.sh:699:L5 = PostgreSQL authentication
./fineract-audit.sh:717:If Docker networking and PostgreSQL are healthy but Fineract
./audit-fineract-20260816_101006/REPORT.md:90:psql (PostgreSQL) 17.10 (Debian 17.10-0+deb13u1)
./audit-fineract-20260816_101006/REPORT.md:123:  fineract-db:
./audit-fineract-20260816_101006/REPORT.md:124:    image: postgres:17
./audit-fineract-20260816_101006/REPORT.md:125:    container_name: fineract-db
./audit-fineract-20260816_101006/REPORT.md:127:      POSTGRES_USER: postgres
./audit-fineract-20260816_101006/REPORT.md:128:      POSTGRES_PASSWORD: ***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:129:      POSTGRES_DB: fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:131:      - fineract_postgres_data:/var/lib/postgresql/data
./audit-fineract-20260816_101006/REPORT.md:135:      test: ["CMD-SHELL", "pg_isready -U postgres -d fineract_tenants"]
./audit-fineract-20260816_101006/REPORT.md:144:      fineract-db:
./audit-fineract-20260816_101006/REPORT.md:149:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./audit-fineract-20260816_101006/REPORT.md:151:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:155:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:156:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:159:  fineract_postgres_data:
./audit-fineract-20260816_101006/REPORT.md:172:./docker-compose-postgresql-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:173:./docker-compose-postgresql-kafka-msk.yml
./audit-fineract-20260816_101006/REPORT.md:174:./docker-compose-postgresql-kafka.yml
./audit-fineract-20260816_101006/REPORT.md:175:./docker-compose-postgresql-test-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:176:./docker-compose-postgresql-test.yml
./audit-fineract-20260816_101006/REPORT.md:177:./docker-compose-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:189:6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf   postgres:17                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              5 hours ago    Up 5 hours (healthy)           0.0.0.0:5433->5432/tcp, :::5433->5432/tcp                                                        fineract-db
./audit-fineract-20260816_101006/REPORT.md:195:695b44f7b72b4aace8dbfd4fefdccf5da6ae8ca07f70e3223f234c5a8158cfe0   postgres:15                                          "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              41 hours ago   Up 41 hours (healthy)          5432/tcp                                                                                         btcpayserver-postgres-1
./audit-fineract-20260816_101006/REPORT.md:196:1a6d1891beeebf7ee6b753521d340633a7eab6c72fa230656d149078013b9809   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Created                                                                                                                         oracle-forge-postgres-1
./audit-fineract-20260816_101006/REPORT.md:202:42b88eabca6e88cdbadc8b6242a71f8c49b037210a62b28119faa936aba0b4cc   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              2 days ago     Up 2 days                      0.0.0.0:5432->5432/tcp, :::5432->5432/tcp                                                        testsystemoracleflash-postgres-1
./audit-fineract-20260816_101006/REPORT.md:214:79c325f47dade3de2d352c269ff3b5cd9ea9cb5305b62686f069aa91b6df16b5   postgres:15-alpine                                   "docker-entrypoint.sh postgres"                                                                                                                                                                                                                                                                                                              3 days ago     Exited (0) 3 days ago                                                                                                           fin_kong_db
./audit-fineract-20260816_101006/REPORT.md:246:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:250:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:251:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:252:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:261:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:265:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:266:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:267:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:322:Name=/fineract-db
./audit-fineract-20260816_101006/REPORT.md:323:Image=postgres:17
./audit-fineract-20260816_101006/REPORT.md:337:PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/lib/postgresql/17/bin
./audit-fineract-20260816_101006/REPORT.md:338:PGDATA=/var/lib/postgresql/data
./audit-fineract-20260816_101006/REPORT.md:341:POSTGRES_DB=fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:342:POSTGRES_PASSWORD=***REDACTED***
./audit-fineract-20260816_101006/REPORT.md:343:POSTGRES_USER=postgres
./audit-fineract-20260816_101006/REPORT.md:346:{"fineract_default":{"IPAMConfig":null,"Links":null,"Aliases":["fineract-db","fineract-db"],"MacAddress":"02:42:ac:19:00:02","NetworkID":"50830222d28e7e309bad1ccfb737d9ac328ea703e57fcbf4a9b6eae11b494072","EndpointID":"0ce06b3b242b536e323e17e866422ac370027cd07ef9da29c37f402430ff78ac","Gateway":"172.25.0.1","IPAddress":"172.25.0.2","IPPrefixLen":16,"IPv6Gateway":"","GlobalIPv6Address":"","GlobalIPv6PrefixLen":0,"DriverOpts":null,"DNSNames":["fineract-db","6862836913c6"]}}
./audit-fineract-20260816_101006/REPORT.md:394:                "Name": "fineract-db",
./audit-fineract-20260816_101006/REPORT.md:460:local     btcpayserver_postgres_data
./audit-fineract-20260816_101006/REPORT.md:482:local     fineract_fineract_postgres_data
./audit-fineract-20260816_101006/REPORT.md:498:$ docker volume inspect fineract_fineract_postgres_data
./audit-fineract-20260816_101006/REPORT.md:506:            "com.docker.compose.volume": "fineract_postgres_data"
./audit-fineract-20260816_101006/REPORT.md:508:        "Mountpoint": "/var/lib/docker/volumes/fineract_fineract_postgres_data/_data",
./audit-fineract-20260816_101006/REPORT.md:509:        "Name": "fineract_fineract_postgres_data",
./audit-fineract-20260816_101006/REPORT.md:673:$ docker exec fineract getent hosts fineract-db
./audit-fineract-20260816_101006/REPORT.md:681:$ docker exec fineract sh -c cat /dev/tcp/fineract-db/5432 >/dev/null 2>&1
./audit-fineract-20260816_101006/REPORT.md:688:$ docker inspect fineract-db --format {{json .State.Health}}
./audit-fineract-20260816_101006/REPORT.md:689:{"Status":"healthy","FailingStreak":0,"Log":[{"Start":"2026-08-16T10:09:44.466083444+02:00","End":"2026-08-16T10:09:44.550958504+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:49.55206051+02:00","End":"2026-08-16T10:09:49.636611436+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:54.637453767+02:00","End":"2026-08-16T10:09:54.729532249+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:09:59.730541145+02:00","End":"2026-08-16T10:09:59.837329003+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"},{"Start":"2026-08-16T10:10:04.83780125+02:00","End":"2026-08-16T10:10:04.928101532+02:00","ExitCode":0,"Output":"/var/run/postgresql:5432 - accepting connections\n"}]}
./audit-fineract-20260816_101006/REPORT.md:692:## POSTGRES VERSION
./audit-fineract-20260816_101006/REPORT.md:695:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT version();
./audit-fineract-20260816_101006/REPORT.md:698: PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:706:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c SELECT current_database(), current_user, inet_server_addr(), inet_server_port();
./audit-fineract-20260816_101006/REPORT.md:709: fineract_tenants | postgres     |                  |                 
./audit-fineract-20260816_101006/REPORT.md:717:$ docker exec fineract-db psql -U postgres -d postgres -c \l
./audit-fineract-20260816_101006/REPORT.md:721: fineract_tenants | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
./audit-fineract-20260816_101006/REPORT.md:722: postgres         | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | 
./audit-fineract-20260816_101006/REPORT.md:723: template0        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
./audit-fineract-20260816_101006/REPORT.md:724:                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
./audit-fineract-20260816_101006/REPORT.md:725: template1        | postgres | UTF8     | libc            | en_US.utf8 | en_US.utf8 |        |           | =c/postgres          +
./audit-fineract-20260816_101006/REPORT.md:726:                  |          |          |                 |            |            |        |           | postgres=CTc/postgres
./audit-fineract-20260816_101006/REPORT.md:734:$ docker exec fineract-db psql -U postgres -d postgres -c \du
./audit-fineract-20260816_101006/REPORT.md:738: postgres  | Superuser, Create role, Create DB, Replication, Bypass RLS
./audit-fineract-20260816_101006/REPORT.md:745:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c \dn
./audit-fineract-20260816_101006/REPORT.md:757:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:772:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:787:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:817:## POSTGRES CONNECTIONS
./audit-fineract-20260816_101006/REPORT.md:820:$ docker exec fineract-db psql -U postgres -d fineract_tenants -c 
./audit-fineract-20260816_101006/REPORT.md:833: postgres |                  |             |        |     1
./audit-fineract-20260816_101006/REPORT.md:834: postgres | psql             |             | active |     1
./audit-fineract-20260816_101006/REPORT.md:947:2026-08-16T03:33:30.830860808Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : Upgrading tenant store DB at fineract-db:5432
./audit-fineract-20260816_101006/REPORT.md:948:2026-08-16T03:33:30.830913984Z 2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
./audit-fineract-20260816_101006/REPORT.md:1155:2026-08-16T03:33:32.058329410Z 	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
./audit-fineract-20260816_101006/REPORT.md:1163:2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1164:2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1165:2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1166:2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1167:2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1168:2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1169:2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1170:2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1260:2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : Upgrading tenant store DB at fineract-db:5432
./audit-fineract-20260816_101006/REPORT.md:1261:2026-08-16 03:33:30.830 - INFO 1  [      no-tenant] --- [           main] a.f.i.c.s.m.TenantDatabaseUpgradeService : - fineract.tenant.username: postgres
./audit-fineract-20260816_101006/REPORT.md:1294:	at org.apache.fineract.infrastructure.core.service.database.PostgreSQLQueryService.isTablePresent(PostgreSQLQueryService.java:47)
./audit-fineract-20260816_101006/REPORT.md:1299:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1300:	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:1301:	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:1302:	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:1303:	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:1304:	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:1305:	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:1306:	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:1319:## POSTGRES LOGS - LAST 500 LINES
./audit-fineract-20260816_101006/REPORT.md:1322:$ docker logs --timestamps --tail 500 fineract-db
./audit-fineract-20260816_101006/REPORT.md:1323:2026-08-16T03:28:11.369628526Z The files belonging to this database system will be owned by user "postgres".
./audit-fineract-20260816_101006/REPORT.md:1332:2026-08-16T03:28:11.370821705Z fixing permissions on existing directory /var/lib/postgresql/data ... ok
./audit-fineract-20260816_101006/REPORT.md:1348:2026-08-16T03:28:12.604558830Z     pg_ctl -D /var/lib/postgresql/data -l logfile start
./audit-fineract-20260816_101006/REPORT.md:1350:2026-08-16T03:28:12.642438921Z waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1351:2026-08-16T03:28:12.643969559Z 2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1371:2026-08-16T03:28:13.236202940Z PostgreSQL init process complete; ready for start up.
./audit-fineract-20260816_101006/REPORT.md:1373:2026-08-16T03:28:13.255104630Z 2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1376:2026-08-16T03:28:13.258679671Z 2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1383:2026-08-16T03:33:30.979951447Z 	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"
./audit-fineract-20260816_101006/REPORT.md:1386:## POSTGRES AUTHENTICATION ERRORS
./audit-fineract-20260816_101006/REPORT.md:1388:The files belonging to this database system will be owned by user "postgres".
./audit-fineract-20260816_101006/REPORT.md:1389:fixing permissions on existing directory /var/lib/postgresql/data ... ok
./audit-fineract-20260816_101006/REPORT.md:1392:    pg_ctl -D /var/lib/postgresql/data -l logfile start
./audit-fineract-20260816_101006/REPORT.md:1393:waiting for server to start....2026-08-16 03:28:12.642 UTC [48] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1394:2026-08-16 03:28:12.643 UTC [48] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1396:PostgreSQL init process complete; ready for start up.
./audit-fineract-20260816_101006/REPORT.md:1397:2026-08-16 03:28:13.255 UTC [1] LOG:  starting PostgreSQL 17.11 (Debian 17.11-1.pgdg13+2) on x86_64-pc-linux-gnu, compiled by gcc (Debian 14.2.0-19) 14.2.0, 64-bit
./audit-fineract-20260816_101006/REPORT.md:1398:2026-08-16 03:28:13.258 UTC [1] LOG:  listening on Unix socket "/var/run/postgresql/.s.PGSQL.5432"
./audit-fineract-20260816_101006/REPORT.md:1402:	Connection matched file "/var/lib/postgresql/data/pg_hba.conf" line 128: "host all all all scram-sha-256"
./audit-fineract-20260816_101006/REPORT.md:1425:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:1456:./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:1457:./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./audit-fineract-20260816_101006/REPORT.md:1458:./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./audit-fineract-20260816_101006/REPORT.md:1459:./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./audit-fineract-20260816_101006/REPORT.md:1460:./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./audit-fineract-20260816_101006/REPORT.md:1461:./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./audit-fineract-20260816_101006/REPORT.md:1462:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1463:./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./audit-fineract-20260816_101006/REPORT.md:1464:./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./audit-fineract-20260816_101006/REPORT.md:1465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:1466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:1467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:1468:./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./audit-fineract-20260816_101006/REPORT.md:1469:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:1470:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1471:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1472:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1473:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1474:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1475:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:1476:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:1495:./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1497:./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./audit-fineract-20260816_101006/REPORT.md:1503:./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./audit-fineract-20260816_101006/REPORT.md:1504:./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./audit-fineract-20260816_101006/REPORT.md:1506:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./audit-fineract-20260816_101006/REPORT.md:1556:./config/docker/env/fineract-postgresql.env:20:# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
./audit-fineract-20260816_101006/REPORT.md:1557:./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:1558:./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:1559:./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./audit-fineract-20260816_101006/REPORT.md:1560:./config/docker/env/fineract-postgresql.env:24:FINERACT_HIKARI_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./audit-fineract-20260816_101006/REPORT.md:1561:./config/docker/env/fineract-postgresql.env:25:# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
./audit-fineract-20260816_101006/REPORT.md:1562:./config/docker/env/fineract-postgresql.env:26:FINERACT_DEFAULT_TENANTDB_PORT=5432
./audit-fineract-20260816_101006/REPORT.md:1563:./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:1569:./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1595:./fineract-command-jdbc/dependencies.gradle:34:            'org.postgresql:postgresql',
./audit-fineract-20260816_101006/REPORT.md:1602:./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml:42:    <changeSet author="fineract" id="command-00004" context="postgresql,mysql">
./audit-fineract-20260816_101006/REPORT.md:1604:./fineract-command-test/dependencies.gradle:37:            'org.postgresql:postgresql',
./audit-fineract-20260816_101006/REPORT.md:1630:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:128:        if ("org.postgresql.Driver".equals(driver)) {
./audit-fineract-20260816_101006/REPORT.md:1631:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/domain/FineractPlatformTenantConnection.java:129:            return "jdbc:postgresql";
./audit-fineract-20260816_101006/REPORT.md:1666:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/DatabaseTypeResolver.java:32:            "com.mysql.jdbc.Driver", DatabaseType.MYSQL, "com.mysql.cj.jdbc.Driver", DatabaseType.MYSQL, "org.postgresql.Driver",
./audit-fineract-20260816_101006/REPORT.md:1669:./fineract-core/src/main/java/org/apache/fineract/infrastructure/core/service/database/JdbcJavaType.java:30:    // Mysql, PostgreSql
./audit-fineract-20260816_101006/REPORT.md:1689:./fineract-db/mifospltaform-tenants-first-time-install.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1690:./fineract-db/mifospltaform-tenants-first-time-install.sql:95:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./audit-fineract-20260816_101006/REPORT.md:1691:./fineract-db/mifospltaform-tenants-first-time-install.sql:121:(1,'default','default','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306',NULL,'root','mysql',1,5,30000,1,60,1,50,1,40,20,10,60,34000,60000);
./audit-fineract-20260816_101006/REPORT.md:1692:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1693:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:57:  `schema_password` varchar(100) NOT NULL DEFAULT 'mysql',
./audit-fineract-20260816_101006/REPORT.md:1694:./fineract-db/multi-tenant-demo-backups/0001-mifos-platform-shared-tenants.sql:69:INSERT INTO `tenants` VALUES (1,'default','Default Demo Tenant','fineract_default','Asia/Kolkata',NULL,NULL,NULL,NULL,'localhost','3306','root','mysql',1);
./audit-fineract-20260816_101006/REPORT.md:1695:./fineract-db/multi-tenant-demo-backups/bare-bones-demo/bk_bare_bones_demo.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1696:./fineract-db/multi-tenant-demo-backups/bk_mifostenant_default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1697:./fineract-db/multi-tenant-demo-backups/ceda/bk_ceda_trial.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1698:./fineract-db/multi-tenant-demo-backups/ceda/bk_core_with_custom_and_coa.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1699:./fineract-db/multi-tenant-demo-backups/default-demo/bk_mifostenant-default.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1700:./fineract-db/multi-tenant-demo-backups/latam-demo/bk_latam.sql:20:-- MySQL dump 10.13  Distrib 5.1.60, for Win32 (ia32)
./audit-fineract-20260816_101006/REPORT.md:1701:./fineract-db/old-schema-files/0001a-mifosplatform-core-ddl-latest.sql:154:/* used to link MySql tables to Mifos X application tables for additional data needs */
./audit-fineract-20260816_101006/REPORT.md:1702:./fineract-db/old-schema-files/0002-mifosx-base-reference-data-utf8.sql:20:﻿-- currency symbols may not apply through command line on windows so use a different client like mysql workbench
./audit-fineract-20260816_101006/REPORT.md:1746:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:65:The corresponding database migration scripts are shipped with the Spring Batch core module under the `org.springframework.batch.core` package. They are only available as native scripts and are named as `schema-*.sql` where `*` is the short name of the database platform. For MySQL it's called `schema-mysql.sql` and for PostgreSQL it's called `schema-postgresql.sql`.
./audit-fineract-20260816_101006/REPORT.md:1747:./fineract-doc/src/docs/en/chapters/architecture/batch-jobs.adoc:76:In addition to not opening a lot of transactions, the processing could also benefit from JDBC batching. The last step - writing the result into the database - collects all the processed items and then writes it to the database; both for MySQL and PostgreSQL (the databases supported by Fineract) are capable of grouping multiple DML (INSERT/UPDATE/DELETE) statements and sending them in one round-trip, optimizing the data being sent over the network and granting the possibility to the underlying database engine to enhance the processing.
./audit-fineract-20260816_101006/REPORT.md:1748:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:9:https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL[MySQL and MariaDB support exists and is deprecated -- it will eventually be removed entirely].
./audit-fineract-20260816_101006/REPORT.md:1753:./fineract-doc/src/docs/en/chapters/architecture/persistence.adoc:24:|`org.postgresql.Driver`
./audit-fineract-20260816_101006/REPORT.md:1756:./fineract-doc/src/docs/en/chapters/architecture/reliable-event-framework.adoc:99:|BLOB (MySQL/MariaDB), BYTEA (PostgreSQL)
./audit-fineract-20260816_101006/REPORT.md:1758:./fineract-doc/src/docs/en/chapters/features/loan-origination-details.adoc:494:Report queries join `m_loan_originator_mapping` and `m_loan_originator` via a CTE. Multiple originators per loan are aggregated into a comma-separated string (`STRING_AGG` on PostgreSQL, `GROUP_CONCAT` on MySQL). The resulting column is `originator_external_ids`. Loans without originators have `NULL` in this column.
./audit-fineract-20260816_101006/REPORT.md:1759:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:99:| created_on_utc       | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1760:./fineract-doc/src/docs/en/chapters/features/pause-delinquency.adoc:101:| last_modified_on_utc | DATETIME(6) / TIMESTAMP WITH TIME ZONE | not null                              | Audit field - MySQL: DATETIME(6), PostgreSQL: TIMESTAMP WITH TIME ZONE
./audit-fineract-20260816_101006/REPORT.md:1761:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:801:| `json_model` | LONGTEXT (MySQL/MariaDB) / TEXT (PostgreSQL) | Serialized model (Gson). `@JsonExclude` on `MathContext`, `MonetaryCurrency`; restored via `forDeserialization()`.
./audit-fineract-20260816_101006/REPORT.md:1762:./fineract-doc/src/docs/en/chapters/features/working-capital-amortization-schedule.adoc:803:| `last_modified_on_utc` | DATETIME(6) / TIMESTAMP WITH TIME ZONE | Audit. MySQL / PostgreSQL.
./audit-fineract-20260816_101006/REPORT.md:1763:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:78:Before running Fineract you must first start a <<Database support,supported relational database server>> and ensure the `fineract_default` and `fineract_tenants` databases exist. Detailed steps for database preparation are left as an exercise for the reader. You can find ideas on how to prepare your database in the `build-mariadb.yml`, `build-mysql.yml`, and `build-postgresql.yml` files in source control, and in <<Database Setup>>.
./audit-fineract-20260816_101006/REPORT.md:1765:./fineract-doc/src/docs/en/chapters/release/process-step09.adoc:81:The PostgreSQL driver is included. To use MySQL or MariaDB, download the appropriate JDBC driver from the vendor's website and supply it at runtime via `-Dloader.path=/path/to/driver.jar`.
./audit-fineract-20260816_101006/REPORT.md:1766:./fineract-doc/src/docs/en/chapters/security/oidc-federation-google.adoc:443:# Query the database (replace with your MariaDB/PostgreSQL connection details)
./audit-fineract-20260816_101006/REPORT.md:1768:./fineract-doc/src/docs/en/chapters/testing/cucumber.adoc:27:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1777:./fineract-doc/src/docs/en/chapters/testing/integration.adoc:29:* *Database*: MariaDB 12.2, PostgreSQL 18.3, or MySQL 9.1
./audit-fineract-20260816_101006/REPORT.md:1790:./fineract-e2e-tests-core/build.gradle:105:    testImplementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1792:./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties:50:fineract-test.db.protocol=${TESTDB_PROTOCOL:jdbc:postgresql}
./audit-fineract-20260816_101006/REPORT.md:1793:./fineract-e2e-tests-runner/build.gradle:75:    testImplementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1826:./fineract-provider/build.gradle:198:    driver 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1830:./fineract-provider/build.gradle:210:            it.moduleVersion.id.group != 'org.postgresql'
./audit-fineract-20260816_101006/REPORT.md:1835:./fineract-provider/build.gradle:241:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./audit-fineract-20260816_101006/REPORT.md:1836:./fineract-provider/build.gradle:249:        def sql = Sql.newInstance('jdbc:postgresql://localhost:5432/', pgUser, pgPassword, 'org.postgresql.Driver')
./audit-fineract-20260816_101006/REPORT.md:1845:./fineract-provider/build.gradle:351:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:1898:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/core/service/migration/DatabaseAwareMigrationContextProvider.java:30:    private static final Map<DatabaseType, String> CONTEXT_MAPPING = Map.of(DatabaseType.MYSQL, "mysql", DatabaseType.POSTGRESQL,
./audit-fineract-20260816_101006/REPORT.md:1904:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/dataqueries/service/DatatableWriteServiceImpl.java:290:            // in case of non-multirow, the primary key of the table is the FK and MySQL and PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:1913:./fineract-provider/src/main/java/org/apache/fineract/infrastructure/jobs/config/FineractDataFieldMaxValueIncrementerFactory.java:38:    private static final List<DatabaseType> SUPPORTED_DATABASE_TYPES = List.of(MARIADB, MYSQL, POSTGRES);
./audit-fineract-20260816_101006/REPORT.md:1927:./fineract-provider/src/main/java/org/apache/fineract/organisation/provisioning/service/ProvisioningCategoryWritePlatformServiceJpaRepositoryImpl.java:115:        // and maps cleanly to Boolean across PostgreSQL (native bool) and MySQL/MariaDB (BIGINT 1/0).
./audit-fineract-20260816_101006/REPORT.md:1933:./fineract-provider/src/main/resources/application.properties:58:fineract.tenant.password=${FINERACT_DEFAULT_TENANTDB_PWD:postgres}
./audit-fineract-20260816_101006/REPORT.md:1947:./fineract-provider/src/main/resources/application.properties:471:spring.datasource.hikari.driverClassName=${FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME:org.postgresql.Driver}
./audit-fineract-20260816_101006/REPORT.md:1948:./fineract-provider/src/main/resources/application.properties:472:spring.datasource.hikari.jdbcUrl=${FINERACT_HIKARI_JDBC_URL:jdbc:postgresql://localhost:5432/fineract_tenants}
./audit-fineract-20260816_101006/REPORT.md:1950:./fineract-provider/src/main/resources/application.properties:474:spring.datasource.hikari.password=${FINERACT_HIKARI_PASSWORD:postgres}
./audit-fineract-20260816_101006/REPORT.md:2024:./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml:55:   <changeSet id="3" author="fineract" context="postgresql,mysql">
./audit-fineract-20260816_101006/REPORT.md:2116:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/campaigns/email/service/EmailReadPlatformServiceImplTest.java:69:        // isPostgreSQL not checked if isMySQL is true
./audit-fineract-20260816_101006/REPORT.md:2124:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:68:    public static final String MASTER_DB_JDBC_URL = "jdbc:postgresql://" + MASTER_DB_SERVER + ":" + MASTER_DB_SERVER_PORT + "/"
./audit-fineract-20260816_101006/REPORT.md:2125:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:77:    public static final String READONLY_DB_JDBC_URL = "jdbc:postgresql://" + READONLY_DB_SERVER + ":" + READONLY_DB_SERVER_PORT + "/"
./audit-fineract-20260816_101006/REPORT.md:2126:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:86:    public static final String MASTER_DB_DRIVER_CLASS_NAME = "org.postgresql.Driver";
./audit-fineract-20260816_101006/REPORT.md:2127:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/DataSourcePerTenantServiceFactoryTest.java:133:        given(databaseMetaData.getURL()).willReturn("jdbc:postgresql://localhost:5432/fineract_tenants");
./audit-fineract-20260816_101006/REPORT.md:2128:./fineract-provider/src/test/java/org/apache/fineract/infrastructure/core/persistence/visibility/JpaJdbcSameTransactionVisibilityTest.java:223:        dataSource.setDriverClassName("org.postgresql.Driver");
./audit-fineract-20260816_101006/REPORT.md:2148:./fineract-security/dependencies.gradle:29:    implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:2149:./fineract-security/src/main/java/org/apache/fineract/infrastructure/security/service/SqlInjectionPreventerServiceImpl.java:26:import org.postgresql.core.Utils;
./audit-fineract-20260816_101006/REPORT.md:2224:./integration-tests/build.gradle:71:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2281:./oauth2-tests/build.gradle:67:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2291:./twofactor-tests/build.gradle:64:                    jvmArgs += '-Dspring.datasource.hikari.driverClassName=org.postgresql.Driver -Dspring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants -Dspring.datasource.hikari.username=root -Dspring.datasource.hikari.password=postgres -Dfineract.tenant.host=localhost -Dfineract.tenant.port=5432 -Dfineract.tenant.username=root -Dfineract.tenant.password=postgres'
./audit-fineract-20260816_101006/REPORT.md:2296:./fix-fineract.sh:21:until docker compose exec fineract-db mariadb-admin ping -h localhost --silent 2>/dev/null; do
./audit-fineract-20260816_101006/REPORT.md:2306:./docker-compose.yml.mariadb-backup:30:      - FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:2312:./docker-compose.yml:28:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./audit-fineract-20260816_101006/REPORT.md:2314:./docker-compose.yml:30:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:2315:./docker-compose.yml:31:      FINERACT_DEFAULT_TENANTDB_PWD: postgres
./audit-fineract-20260816_101006/REPORT.md:2318:./docker-compose.yml:34:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2319:./docker-compose.yml:35:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2321:./fineract-audit.sh:392:        'password|authentication|jdbc|hikari|postgres|mariadb|mysql|database|datasource|tenant|connection|exception|error|fatal|caused by' \
./audit-fineract-20260816_101006/REPORT.md:2322:./fineract-audit.sh:436:    'jdbc:(postgresql|mariadb|mysql)|org\.postgresql|org\.mariadb|mysql|mariadb|fineractmysql|FINERACT_HIKARI|TENANTDB' \
./audit-fineract-20260816_101006/REPORT.md:2325:./fineract-audit.sh:468:    'fineract-db|jdbc:postgresql|org\.postgresql|POSTGRES' \
./audit-fineract-20260816_101006/REPORT.md:2334:./audit-fineract-20260816_101006/REPORT.md:149:      FINERACT_DEFAULT_TENANTDB_HOSTNAME: fineract-db
./audit-fineract-20260816_101006/REPORT.md:2336:./audit-fineract-20260816_101006/REPORT.md:151:      FINERACT_DEFAULT_TENANTDB_UID: postgres
./audit-fineract-20260816_101006/REPORT.md:2340:./audit-fineract-20260816_101006/REPORT.md:155:      FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2341:./audit-fineract-20260816_101006/REPORT.md:156:      FINERACT_HIKARI_JDBC_URL: jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2347:./audit-fineract-20260816_101006/REPORT.md:246:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:2351:./audit-fineract-20260816_101006/REPORT.md:250:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2352:./audit-fineract-20260816_101006/REPORT.md:251:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2353:./audit-fineract-20260816_101006/REPORT.md:252:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2355:./audit-fineract-20260816_101006/REPORT.md:261:FINERACT_DEFAULT_TENANTDB_HOSTNAME=fineract-db
./audit-fineract-20260816_101006/REPORT.md:2359:./audit-fineract-20260816_101006/REPORT.md:265:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2360:./audit-fineract-20260816_101006/REPORT.md:266:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2361:./audit-fineract-20260816_101006/REPORT.md:267:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2362:./audit-fineract-20260816_101006/REPORT.md:1163:2026-08-16T03:33:32.058348729Z Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2363:./audit-fineract-20260816_101006/REPORT.md:1164:2026-08-16T03:33:32.058351264Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:2364:./audit-fineract-20260816_101006/REPORT.md:1165:2026-08-16T03:33:32.058353845Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:2365:./audit-fineract-20260816_101006/REPORT.md:1166:2026-08-16T03:33:32.058356194Z 	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:2366:./audit-fineract-20260816_101006/REPORT.md:1167:2026-08-16T03:33:32.058361240Z 	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:2367:./audit-fineract-20260816_101006/REPORT.md:1168:2026-08-16T03:33:32.058363834Z 	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:2368:./audit-fineract-20260816_101006/REPORT.md:1169:2026-08-16T03:33:32.058366383Z 	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:2369:./audit-fineract-20260816_101006/REPORT.md:1170:2026-08-16T03:33:32.058368829Z 	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:2370:./audit-fineract-20260816_101006/REPORT.md:1299:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2371:./audit-fineract-20260816_101006/REPORT.md:1300:	at org.postgresql.core.v3.ConnectionFactoryImpl.doAuthentication(ConnectionFactoryImpl.java:835)
./audit-fineract-20260816_101006/REPORT.md:2372:./audit-fineract-20260816_101006/REPORT.md:1301:	at org.postgresql.core.v3.ConnectionFactoryImpl.tryConnect(ConnectionFactoryImpl.java:307)
./audit-fineract-20260816_101006/REPORT.md:2373:./audit-fineract-20260816_101006/REPORT.md:1302:	at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:365)
./audit-fineract-20260816_101006/REPORT.md:2374:./audit-fineract-20260816_101006/REPORT.md:1303:	at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:52)
./audit-fineract-20260816_101006/REPORT.md:2375:./audit-fineract-20260816_101006/REPORT.md:1304:	at org.postgresql.jdbc.PgConnection.<init>(PgConnection.java:290)
./audit-fineract-20260816_101006/REPORT.md:2376:./audit-fineract-20260816_101006/REPORT.md:1305:	at org.postgresql.Driver.makeConnection(Driver.java:448)
./audit-fineract-20260816_101006/REPORT.md:2377:./audit-fineract-20260816_101006/REPORT.md:1306:	at org.postgresql.Driver.connect(Driver.java:298)
./audit-fineract-20260816_101006/REPORT.md:2378:./audit-fineract-20260816_101006/REPORT.md:1425:Caused by: org.postgresql.util.PSQLException: FATAL: password authentication failed for user "root"
./audit-fineract-20260816_101006/REPORT.md:2379:./audit-fineract-20260816_101006/REPORT.md:1434:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:2401:./audit-fineract-20260816_101006/REPORT.md:1456:./.github/workflows/liquibase-only-postgresql.yml:82:          FINERACT_DEFAULT_TENANTDB_CONN_PARAMS: ""
./audit-fineract-20260816_101006/REPORT.md:2402:./audit-fineract-20260816_101006/REPORT.md:1457:./.github/workflows/liquibase-only-postgresql.yml:83:          FINERACT_DEFAULT_TENANTDB_DESCRIPTION: "Default Demo Tenant"
./audit-fineract-20260816_101006/REPORT.md:2403:./audit-fineract-20260816_101006/REPORT.md:1458:./.github/workflows/liquibase-only-postgresql.yml:84:          FINERACT_DEFAULT_TENANTDB_HOSTNAME: "localhost"
./audit-fineract-20260816_101006/REPORT.md:2404:./audit-fineract-20260816_101006/REPORT.md:1459:./.github/workflows/liquibase-only-postgresql.yml:85:          FINERACT_DEFAULT_TENANTDB_IDENTIFIER: "default"
./audit-fineract-20260816_101006/REPORT.md:2405:./audit-fineract-20260816_101006/REPORT.md:1460:./.github/workflows/liquibase-only-postgresql.yml:86:          FINERACT_DEFAULT_TENANTDB_NAME: "fineract_default"
./audit-fineract-20260816_101006/REPORT.md:2406:./audit-fineract-20260816_101006/REPORT.md:1461:./.github/workflows/liquibase-only-postgresql.yml:87:          FINERACT_DEFAULT_TENANTDB_PORT: "5432"
./audit-fineract-20260816_101006/REPORT.md:2407:./audit-fineract-20260816_101006/REPORT.md:1462:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2408:./audit-fineract-20260816_101006/REPORT.md:1463:./.github/workflows/liquibase-only-postgresql.yml:89:          FINERACT_DEFAULT_TENANTDB_TIMEZONE: "Asia/Kolkata"
./audit-fineract-20260816_101006/REPORT.md:2409:./audit-fineract-20260816_101006/REPORT.md:1464:./.github/workflows/liquibase-only-postgresql.yml:90:          FINERACT_DEFAULT_TENANTDB_UID: "root"
./audit-fineract-20260816_101006/REPORT.md:2410:./audit-fineract-20260816_101006/REPORT.md:1465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:2411:./audit-fineract-20260816_101006/REPORT.md:1466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:2412:./audit-fineract-20260816_101006/REPORT.md:1467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2413:./audit-fineract-20260816_101006/REPORT.md:1468:./.github/workflows/liquibase-only-postgresql.yml:94:          FINERACT_HIKARI_USERNAME: "root"
./audit-fineract-20260816_101006/REPORT.md:2414:./audit-fineract-20260816_101006/REPORT.md:1469:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2415:./audit-fineract-20260816_101006/REPORT.md:1470:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2416:./audit-fineract-20260816_101006/REPORT.md:1471:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2417:./audit-fineract-20260816_101006/REPORT.md:1472:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2418:./audit-fineract-20260816_101006/REPORT.md:1473:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2419:./audit-fineract-20260816_101006/REPORT.md:1474:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2420:./audit-fineract-20260816_101006/REPORT.md:1475:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2421:./audit-fineract-20260816_101006/REPORT.md:1476:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2422:./audit-fineract-20260816_101006/REPORT.md:1477:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:2430:./audit-fineract-20260816_101006/REPORT.md:1485:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:2438:./.github/workflows/build-docker.yml:19:        db_type: [mariadb, postgresql]
./audit-fineract-20260816_101006/REPORT.md:2439:./.github/workflows/build-docker.yml:23:          - db_type: postgresql
./audit-fineract-20260816_101006/REPORT.md:2440:./.github/workflows/build-docker.yml:24:            compose_file: docker-compose-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2441:./.github/workflows/build-e2e-tests.yml:28:      COMPOSE_FILE: docker-compose-postgresql-test-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:2442:./.github/workflows/build-postgresql.yml:1:name: Fineract Docker & Unit- & Integration tests - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2443:./.github/workflows/build-postgresql.yml:14:    name: PostgreSQL Tests (Shard ${{ matrix.shard_index }} of ${{ matrix.total_shards }})
./audit-fineract-20260816_101006/REPORT.md:2444:./.github/workflows/build-postgresql.yml:29:      COMPOSE_FILE: docker-compose-postgresql-test.yml
./audit-fineract-20260816_101006/REPORT.md:2445:./.github/workflows/build-postgresql.yml:30:      DOCKER_LOG_DIR: ci-logs/postgresql-shard-${{ matrix.shard_index }}
./audit-fineract-20260816_101006/REPORT.md:2446:./.github/workflows/build-postgresql.yml:115:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host_name'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''MESSAGE_GATEWAY'\'')"'
./audit-fineract-20260816_101006/REPORT.md:2447:./.github/workflows/build-postgresql.yml:119:            docker compose -f "$COMPOSE_FILE" exec -T db sh -lc 'PGPASSWORD="$POSTGRES_PASSWORD" psql -U "$POSTGRES_USER" -d fineract_default -c "UPDATE c_external_service_properties SET value = '\''host.docker.internal'\'' WHERE name = '\''host'\'' AND external_service_id = (SELECT id FROM c_external_service WHERE name = '\''SMTP_Email_Account'\'')"'
./audit-fineract-20260816_101006/REPORT.md:2448:./.github/workflows/build-postgresql.yml:206:          name: test-results-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:2449:./.github/workflows/build-postgresql.yml:232:          name: server-logs-postgresql-shard-${{ matrix.shard_index }}-attempt-${{ github.run_attempt }}
./audit-fineract-20260816_101006/REPORT.md:2450:./.github/workflows/full-build-ci.yml:82:  run-integrations-tests-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2451:./.github/workflows/full-build-ci.yml:84:    uses: ./.github/workflows/build-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2452:./.github/workflows/full-build-ci.yml:106:  run-liquibase-only-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2453:./.github/workflows/full-build-ci.yml:108:    uses: ./.github/workflows/liquibase-only-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2454:./.github/workflows/full-build-ci.yml:158:  run-integration-tests-sequentially-on-postgresql:
./audit-fineract-20260816_101006/REPORT.md:2455:./.github/workflows/full-build-ci.yml:160:    uses: ./.github/workflows/run-integration-test-sequentially-postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2456:./.github/workflows/liquibase-only-postgresql.yml:1:name: Fineract Liquibase Only mode - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2457:./.github/workflows/liquibase-only-postgresql.yml:18:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2458:./.github/workflows/liquibase-only-postgresql.yml:19:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2459:./.github/workflows/liquibase-only-postgresql.yml:23:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2460:./.github/workflows/liquibase-only-postgresql.yml:24:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2461:./.github/workflows/liquibase-only-postgresql.yml:25:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./audit-fineract-20260816_101006/REPORT.md:2462:./.github/workflows/liquibase-only-postgresql.yml:69:      - name: Verify PostgreSQL connection
./audit-fineract-20260816_101006/REPORT.md:2463:./.github/workflows/liquibase-only-postgresql.yml:71:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./audit-fineract-20260816_101006/REPORT.md:2464:./.github/workflows/liquibase-only-postgresql.yml:88:          FINERACT_DEFAULT_TENANTDB_PWD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2465:./.github/workflows/liquibase-only-postgresql.yml:91:          FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME: "org.postgresql.Driver"
./audit-fineract-20260816_101006/REPORT.md:2466:./.github/workflows/liquibase-only-postgresql.yml:92:          FINERACT_HIKARI_JDBC_URL: "jdbc:postgresql://localhost:5432/fineract_tenants"
./audit-fineract-20260816_101006/REPORT.md:2467:./.github/workflows/liquibase-only-postgresql.yml:93:          FINERACT_HIKARI_PASSWORD: "postgres"
./audit-fineract-20260816_101006/REPORT.md:2468:./.github/workflows/regression-safety-db-changes.yml:77:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2469:./.github/workflows/regression-safety-db-changes.yml:78:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2470:./.github/workflows/regression-safety-db-changes.yml:82:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2471:./.github/workflows/regression-safety-db-changes.yml:83:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2472:./.github/workflows/regression-safety-db-changes.yml:85:          --health-cmd="pg_isready -q -d postgres -U root"
./audit-fineract-20260816_101006/REPORT.md:2473:./.github/workflows/regression-safety-db-changes.yml:92:      DB_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2474:./.github/workflows/regression-safety-db-changes.yml:106:        --spring.datasource.hikari.driverClassName=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2475:./.github/workflows/regression-safety-db-changes.yml:107:        --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2477:./.github/workflows/regression-safety-db-changes.yml:109:        --spring.datasource.hikari.password=postgres
./audit-fineract-20260816_101006/REPORT.md:2479:./.github/workflows/regression-safety-db-changes.yml:113:        --fineract.tenant.password=postgres
./audit-fineract-20260816_101006/REPORT.md:2480:./.github/workflows/regression-safety-db-changes.yml:163:      - name: Wait for PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2481:./.github/workflows/regression-safety-db-changes.yml:166:            echo "Waiting for postgres..."
./audit-fineract-20260816_101006/REPORT.md:2482:./.github/workflows/regression-safety-db-changes.yml:238:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2483:./.github/workflows/regression-safety-db-changes.yml:249:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2484:./.github/workflows/regression-safety-db-changes.yml:261:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2485:./.github/workflows/regression-safety-db-changes.yml:262:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2487:./.github/workflows/regression-safety-db-changes.yml:264:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2489:./.github/workflows/regression-safety-db-changes.yml:268:          --fineract.tenant.password=postgres" || {
./audit-fineract-20260816_101006/REPORT.md:2490:./.github/workflows/regression-safety-db-changes.yml:333:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2491:./.github/workflows/regression-safety-db-changes.yml:343:          PGPASSWORD=postgres psql -h localhost -U root -d postgres \
./audit-fineract-20260816_101006/REPORT.md:2492:./.github/workflows/run-integration-test-sequentially-postgresql.yml:1:name: Fineract Cargo & Unit- & Integration tests - Sequential Execution - PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2493:./.github/workflows/run-integration-test-sequentially-postgresql.yml:26:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2494:./.github/workflows/run-integration-test-sequentially-postgresql.yml:27:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2495:./.github/workflows/run-integration-test-sequentially-postgresql.yml:31:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2496:./.github/workflows/run-integration-test-sequentially-postgresql.yml:32:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2497:./.github/workflows/run-integration-test-sequentially-postgresql.yml:33:        options: --health-cmd="pg_isready -q -d postgres -U root" --health-interval=5s --health-timeout=2s --health-retries=12
./audit-fineract-20260816_101006/REPORT.md:2498:./.github/workflows/run-integration-test-sequentially-postgresql.yml:79:      - name: Verify PostgreSQL connection
./audit-fineract-20260816_101006/REPORT.md:2499:./.github/workflows/run-integration-test-sequentially-postgresql.yml:81:          while ! pg_isready -d postgres -U root -h 127.0.0.1 -p 5432 ; do
./audit-fineract-20260816_101006/REPORT.md:2500:./.github/workflows/run-integration-test-sequentially-postgresql.yml:110:          ./gradlew --no-daemon --console=plain test -x :twofactor-tests:test -x :oauth2-test:test -x :fineract-e2e-tests-runner:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2501:./.github/workflows/run-integration-test-sequentially-postgresql.yml:111:          ./gradlew --no-daemon --console=plain :twofactor-tests:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2502:./.github/workflows/run-integration-test-sequentially-postgresql.yml:112:          ./gradlew --no-daemon --console=plain :oauth2-tests:test -PdbType=postgresql -x buildJavaSdk
./audit-fineract-20260816_101006/REPORT.md:2503:./.github/workflows/smoke-messaging.yml:22:            compose_file: docker-compose-postgresql-activemq.yml
./audit-fineract-20260816_101006/REPORT.md:2504:./.github/workflows/smoke-messaging.yml:24:            compose_file: docker-compose-postgresql-kafka.yml
./audit-fineract-20260816_101006/REPORT.md:2505:./.github/workflows/verify-liquibase-backward-compatibility.yml:19:      postgresql:
./audit-fineract-20260816_101006/REPORT.md:2506:./.github/workflows/verify-liquibase-backward-compatibility.yml:20:        image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2507:./.github/workflows/verify-liquibase-backward-compatibility.yml:24:          POSTGRES_USER: root
./audit-fineract-20260816_101006/REPORT.md:2508:./.github/workflows/verify-liquibase-backward-compatibility.yml:25:          POSTGRES_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2509:./.github/workflows/verify-liquibase-backward-compatibility.yml:27:          --health-cmd="pg_isready -q -d postgres -U root"
./audit-fineract-20260816_101006/REPORT.md:2510:./.github/workflows/verify-liquibase-backward-compatibility.yml:34:      DB_PASSWORD: postgres
./audit-fineract-20260816_101006/REPORT.md:2511:./.github/workflows/verify-liquibase-backward-compatibility.yml:80:      - name: Wait for PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2512:./.github/workflows/verify-liquibase-backward-compatibility.yml:83:            echo "Waiting for postgres..."
./audit-fineract-20260816_101006/REPORT.md:2513:./.github/workflows/verify-liquibase-backward-compatibility.yml:118:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2514:./.github/workflows/verify-liquibase-backward-compatibility.yml:119:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2516:./.github/workflows/verify-liquibase-backward-compatibility.yml:121:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2518:./.github/workflows/verify-liquibase-backward-compatibility.yml:125:          --fineract.tenant.password=postgres" &
./audit-fineract-20260816_101006/REPORT.md:2519:./.github/workflows/verify-liquibase-backward-compatibility.yml:167:          --spring.datasource.hikari.driverClassName=org.postgresql.Driver \
./audit-fineract-20260816_101006/REPORT.md:2520:./.github/workflows/verify-liquibase-backward-compatibility.yml:168:          --spring.datasource.hikari.jdbcUrl=jdbc:postgresql://localhost:5432/fineract_tenants \
./audit-fineract-20260816_101006/REPORT.md:2522:./.github/workflows/verify-liquibase-backward-compatibility.yml:170:          --spring.datasource.hikari.password=postgres \
./audit-fineract-20260816_101006/REPORT.md:2524:./.github/workflows/verify-liquibase-backward-compatibility.yml:174:          --fineract.tenant.password=postgres" &
./audit-fineract-20260816_101006/REPORT.md:2525:./CONTRIBUTING.md:125:  -x :oauth2-tests:test :fineract-e2e-tests-runner:test -PdbType=postgresql
./audit-fineract-20260816_101006/REPORT.md:2526:./CONTRIBUTING.md:127:in `.github/workflows/build-postgresql.yml` often take an hour or longer to complete.
./audit-fineract-20260816_101006/REPORT.md:2527:./README.md:4:[![Build](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml/badge.svg?branch=develop)](https://github.com/apache/fineract/actions/workflows/build-postgresql.yml)
./audit-fineract-20260816_101006/REPORT.md:2528:./README.md:61:- PostgreSQL running locally, listening on port 5432 with proper permissions (see [below](#database-and-tables) for how to run PostgreSQL in Docker)
./audit-fineract-20260816_101006/REPORT.md:2529:./README.md:128:If you intend to use MariaDB or MySQL (warning: [both are deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL)), you must download the appropriate JDBC driver yourself and override default database settings. When you start the JAR, specify the directory containing the JDBC driver.
./audit-fineract-20260816_101006/REPORT.md:2530:./README.md:197:The official Fineract Docker image includes the PostgreSQL JDBC driver only. MySQL and MariaDB JDBC drivers are
./audit-fineract-20260816_101006/REPORT.md:2531:./README.md:314:JMS based messaging is disabled by default. In `docker-compose-postgresql-activemq.yml` an example is shown, where ActiveMQ is enabled. In that configuration one Spring Batch Manager instance and two Spring Batch Worker instances are created.
./audit-fineract-20260816_101006/REPORT.md:2532:./README.md:327:Kafka support is also disabled by default. In `docker-compose-postgresql-kafka.yml` an example is shown, where self-hosted Kafka is enabled for both External Events and Spring Batch Remote Job execution.
./audit-fineract-20260816_101006/REPORT.md:2533:./README.md:330:An example MSK setup can be found in `docker-compose-postgresql-kafka-msk.yml`.
./audit-fineract-20260816_101006/REPORT.md:2534:./README.md:341:# start postgresql in background
./audit-fineract-20260816_101006/REPORT.md:2535:./README.md:342:docker run --name postgres -p 5432:5432 -e POSTGRES_USER=root -e POSTGRES_PASSWORD=postgres -u nobody:nogroup -d postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2536:./README.md:344:docker rm -f postgres
./audit-fineract-20260816_101006/REPORT.md:2537:./README.md:347:Similarly, for one of the [deprecated](https://cwiki.apache.org/confluence/display/FINERACT/FSIP-9%3A+Standardize+on+PostgreSQL) database backends:
./audit-fineract-20260816_101006/REPORT.md:2538:./README.md:372:In case Fineract and MySQL do not run in UTC, MySQL might save date time values differently from PostgreSQL
./audit-fineract-20260816_101006/REPORT.md:2539:./README.md:375:* ... then PostgreSQL saves the LocalDateTime as is: 2022-08-11 17:15
./audit-fineract-20260816_101006/REPORT.md:2540:./README.md:377:* ... but when we read the date time from PostgreSQL or from MySQL, both systems give us the same value: 2022-08-11 17:15 GMT+2
./audit-fineract-20260816_101006/REPORT.md:2541:./README.md:420:all distributed artifacts. If you need MySQL or MariaDB support (both are deprecated; PostgreSQL is the
./audit-fineract-20260816_101006/REPORT.md:2542:./SECURITY.md:53:- **Physical access to the database server:** If an attacker has OS-level access to the PostgreSQL/MariaDB host, the project assumes the game is already lost.
./audit-fineract-20260816_101006/REPORT.md:2543:./SECURITY.md:77:                                                          [Database (PostgreSQL)]
./audit-fineract-20260816_101006/REPORT.md:2544:./SECURITY.md:95:- **Database**: PostgreSQL recommended.
./audit-fineract-20260816_101006/REPORT.md:2545:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:214:        dependency 'org.liquibase.ext:liquibase-postgresql:4.33.0'
./audit-fineract-20260816_101006/REPORT.md:2546:./buildSrc/src/main/groovy/org.apache.fineract.dependencies.gradle:248:        dependency 'org.postgresql:postgresql:42.7.11'
./audit-fineract-20260816_101006/REPORT.md:2547:./config/docker/compose/postgresql.yml:22:  postgresql:
./audit-fineract-20260816_101006/REPORT.md:2548:./config/docker/compose/postgresql.yml:23:    image: postgres:18.3
./audit-fineract-20260816_101006/REPORT.md:2549:./config/docker/compose/postgresql.yml:25:      - ${PWD}/config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:/docker-entrypoint-initdb.d/01-init.sh:Z,ro
./audit-fineract-20260816_101006/REPORT.md:2550:./config/docker/compose/postgresql.yml:28:      - ${PWD}/config/docker/env/postgresql.env
./audit-fineract-20260816_101006/REPORT.md:2551:./config/docker/compose/postgresql.yml:30:      test: [ "CMD", "pg_isready", "-q", "-d", "postgres", "-U", "root" ]
./audit-fineract-20260816_101006/REPORT.md:2555:./config/docker/env/fineract-postgresql.env:21:FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
./audit-fineract-20260816_101006/REPORT.md:2556:./config/docker/env/fineract-postgresql.env:22:FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://db:5432/fineract_tenants
./audit-fineract-20260816_101006/REPORT.md:2557:./config/docker/env/fineract-postgresql.env:23:FINERACT_HIKARI_USERNAME=postgres
./audit-fineract-20260816_101006/REPORT.md:2558:./config/docker/env/fineract-postgresql.env:27:FINERACT_DEFAULT_TENANTDB_UID=postgres
./audit-fineract-20260816_101006/REPORT.md:2559:./config/docker/env/postgresql.env:20:POSTGRES_USER=root
./audit-fineract-20260816_101006/REPORT.md:2560:./config/docker/env/postgresql.env:21:POSTGRES_PASSWORD=skdcnwauicn2ucnaecasdsajdnizucawencascdca
./audit-fineract-20260816_101006/REPORT.md:2561:./config/docker/env/postgresql.env:22:FINERACT_DB_USER=postgres
./audit-fineract-20260816_101006/REPORT.md:2562:./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:22:export PGPASSWORD=$POSTGRES_PASSWORD;
./audit-fineract-20260816_101006/REPORT.md:2563:./config/docker/postgresql/docker-entrypoint-initdb.d/01-init.sh:23:psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
./audit-fineract-20260816_101006/REPORT.md:2564:./custom/docker/build.gradle:78:        implementation 'org.postgresql:postgresql'
./audit-fineract-20260816_101006/REPORT.md:2565:./docker-compose-custom.yml:23:      file: ./config/docker/compose/postgresql.yml
./audit-fineract-20260816_101006/REPORT.md:2566:./docker-compose-custom.yml:24:      service: postgresql
./audit-fineract-20260816_101006/REPORT.md:2567:./docker-compose-custom.yml:39:      - ./config/docker/env/fineract-postgresql.env
./audit-fineract-20260816_101006/REPORT.md:2568:./docker-compose-development.yml:60:      file: ./config/docker/compose/postgresql.yml

================================================================
## FINERACT ENTRYPOINT FILES
================================================================
./.asf.yaml
./buildSrc/src/main/resources/META-INF/gradle-plugins/org.apache.fineract.gradle.properties
./config/checkstyle/checkstyle.xml
./config/checkstyle/suppressions.xml
./config/docker/compose/activemq.yml
./config/docker/compose/fineract-custom.yml
./config/docker/compose/fineract.yml
./config/docker/compose/logging-loki.yml
./config/docker/compose/mariadb.yml
./config/docker/compose/observability.yml
./config/docker/compose/postgresql.yml
./config/docker/grafana/datasources/datasource.yml
./config/docker/grafana/etc/dashboards.yml
./config/docker/logback/logback-override.xml
./config/docker/prometheus/etc/prometheus.yml
./config/docker/tempo/etc/tempo.yml
./config/fineractdev-cleanup.xml
./config/fineractdev-formatter.xml
./config/spotbugs/exclude.xml
./custom/acme/event/externalevent/src/main/resources/db/custom-changelog/0001_acme_external_event_configuration.xml
./custom/acme/loan/cob/src/main/resources/db/custom-changelog/0001_acme_loan_cob.xml
./custom/acme/loan/job/src/main/resources/db/custom-changelog/0001_acme_loan_job.xml
./custom/acme/loan/starter/src/test/resources/application-test.properties
./custom/acme/loan/starter/src/test/resources/cucumber.properties
./custom/acme/loan/starter/src/test/resources/logback.xml
./custom/acme/note/starter/src/main/resources/db/custom-changelog/0001_acme_note_initial.xml
./custom/acme/note/starter/src/test/resources/application-test.properties
./custom/acme/note/starter/src/test/resources/cucumber.properties
./custom/acme/note/starter/src/test/resources/logback.xml
./docker-compose-community-app.yml
./docker-compose-custom.yml
./docker-compose-development.yml
./docker-compose-mariadb-test.yml
./docker-compose-mariadb.yml
./docker-compose-mysql-test.yml
./docker-compose-mysql.yml
./docker-compose-oauth2-test.yml
./docker-compose-postgresql-activemq.yml
./docker-compose-postgresql-kafka-msk.yml
./docker-compose-postgresql-kafka.yml
./docker-compose-postgresql-test-activemq.yml
./docker-compose-postgresql-test.yml
./docker-compose-postgresql.yml
./docker-compose-twofactor-test.yml
./docker-compose-web-app.yml
./docker-compose.yml
./docker/server.xml
./fineract-accounting/src/main/resources/jpa/accounting/db/changelog/tenant/module/accounting/module-changelog-master.xml
./fineract-branch/src/main/resources/db/changelog/tenant/module/branch/module-changelog-master.xml
./fineract-charge/src/main/resources/jpa/charge/db/changelog/tenant/module/charge/module-changelog-master.xml
./fineract-client/src/test/resources/cucumber.properties
./fineract-command-async/src/test/resources/application-test.properties
./fineract-command-audit/src/test/resources/application-test.properties
./fineract-command-disruptor/src/test/resources/application-test.properties
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/module-changelog-master.xml
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0001_command_init.xml
./fineract-command-jdbc/src/main/resources/db/changelog/tenant/module/command/parts/0002_command_fix_structure.xml
./fineract-command-jdbc/src/test/resources/application-test.properties
./fineract-command/src/test/resources/application-test.properties
./fineract-command/src/test/resources/org/apache/fineract/messages_de.properties
./fineract-command/src/test/resources/org/apache/fineract/messages_en.properties
./fineract-command/src/test/resources/org/apache/fineract/messages.properties
./fineract-document/src/test/resources/application-test.properties
./fineract-e2e-tests-core/src/test/resources/fineract-test-application.properties
./fineract-e2e-tests-runner/src/test/resources/allure.properties
./fineract-e2e-tests-runner/src/test/resources/cucumber.properties
./fineract-e2e-tests-runner/src/test/resources/junit-platform.properties
./fineract-e2e-tests-runner/src/test/resources/logback.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/module-changelog-master.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0001_initial_schema.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0002_asset_schemas.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0003_asset_schemas.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0004_change_purchase_price_ratio_type.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0005_add_sale_and_buyback_command.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0006_asset_schemas.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0007_add_external_asset_owner_transfer_details.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0008_add_mappings.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0009_add_loan_ownership_transfer_events.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0010_external_transafer_status_external_transfer_id_constraints.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0011_set_datetime_precision.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0012_add_external_asset_owner_transfer_index.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0013_add_additional_asset_owner_indices.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0014_add_external_asset_owner_loan_product_configurable_attributes.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0015_add_intermediary_sale_command.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0016_add_external_reference_id.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0017_add_external_asset_owner_loan_product_attr_index.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0018_add_external_asset_owner_transfer_outstanding_interest_strategy.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0019_add_configurable_allowed_loan_statuses.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0020_add_previous_owner_reference.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0021_external_owner_reference_in_journal_entry_aggregation.xml
./fineract-investor/src/main/resources/db/changelog/tenant/module/investor/parts/0022_add_external_asser_owner_create_permission.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/module-changelog-master.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0001_initial_schema.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0002_permissions.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0003_mapping_permissions.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0004_add_global_config_originator_creation.xml
./fineract-loan-origination/src/main/resources/db/changelog/tenant/module/loanorigination/parts/0005_wc_loan_originator_mapping.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/module-changelog-master.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1001_add_audit_fields_to_loan_charge.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1002_add_payment_allocation_rule.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1003_add_loan_product_auto_repayment_down_payment_configuration.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1004_add_external_event_configuration_for_down_payment_transaction_event.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1005_add_loan_product_repayment_start_date_configuration.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1006_add_downpayment_transaction_enum_permissions.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1007_add_loan_product_schedule_extension_for_down_payment_configuration.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1008_add_loan_installment_delinquency_tag.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1009_refactor_loan_Installment_delinquency_tag.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1010_introduce_loan_schedule_type_configuration.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1011_add_delinquency_actions_table.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1012_introduce_loan_schedule_processing_type_configuration.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1013_add_loan_account_delinquency_pause_changed_event.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1014_add_loan_account_custom_snapshot_event.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1015_remove_disable_schedule_extension_column.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1016_add_credit_allocation_rule.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1017_add_fee_and_penalty_adjustments_to_loan.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1018_rename_credited_principal_back_to_credits_amount.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1019_add_fixed_length.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1020_add_re_aged_flag_to_loan_installment.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1021_add_loan_status_change_history.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1022_add_interest_refund_support.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1023_add_charge_off_behaviour.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1024_accrual_adjustment_transaction_type.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1025_store_pre_closure_strategy_to_loan_level.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1026_add_interest_recognition_flag.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1027_add_capitalized_income_transaction_type.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1028_remove_suboptimal_indexes.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1029_add_installment_amount_in_multiples_of_to_loan.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1030_add_loan_undo_contract_termination_event.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1031_loan_merchant_buy_down_fee.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1032_add_classification_to_loan_transaction.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1033_add_reage_reasons_for_loan.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1034_loan_reamortization_parameters.xml
./fineract-loan/src/main/resources/db/changelog/tenant/module/loan/parts/1035_add_tax_to_loan_charge.xml
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/module-changelog-master.xml
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5001_create_progressive_loan_model.xml
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5002_add_contract_termination_transaction.xml
./fineract-progressive-loan/src/main/resources/db/changelog/tenant/module/progressiveloan/parts/5003_add_model_version.xml
./fineract-provider/src/main/resources/application-liquibase-only.properties
./fineract-provider/src/main/resources/application.properties
./fineract-provider/src/main/resources/db/changelog/db.changelog-master.xml
./fineract-provider/src/main/resources/db/changelog/tenant/changelog-tenant.xml
./fineract-provider/src/main/resources/db/changelog/tenant/final-changelog-tenant.xml
./fineract-provider/src/main/resources/db/changelog/tenant/initial-switch-changelog-tenant.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0001_initial_schema.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0002_initial_data.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0003_postgresql_specific_initial_data.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0004_camelcase_column_renaming.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0005_savings_transaction_reversal.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0006_product_loan_disallow_expected_disbursements.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0007_product_loan_higher_than_applied_loan_amount_management.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0008_loan_charge_add_external_id.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0009_hold_reason_savings_account.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0010_lien_allowed_on_savings_account_products.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0011_add_credit_balance_refund_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0012_add_merchantissuedrefund_payoutrefund_goodwillcredit_permissions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0013_remove_topics.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0014_remove_unused_jobs.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0015_add_business_date.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0016_changed_unique_constraint_of_ref_no.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0017_fix_stretchy_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0018_pentaho_reports_to_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0019_refactor_loan_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0020_add_audit_entries.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0021_add_spring_batch_db_structure.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0022_add_batch_business_step_configuration_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0023_use_the_proper_date_or_datetime_type.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0024_add_audit_entries.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0025_add_audit_entries_to_journal_entry.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0026_reversals_for_reversed_transactions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0027_add_charge_refund_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0028_add_charge_refund_charge_type_to_loan_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0029_add_delinquency_buckets.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0030_add_audit_entries_to_business_date.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0031_add_audit_entries_to_client_identifier.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0032_add_some_missing_indexes.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0033_add_audit_entries_to_loan_repayment_schedule_installment.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0034_add_audit_entries_to_note.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0035_add_audit_entries_to_calendar.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0036_add_audit_entries_and_rework_command_source_datetime_fields.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0037_add_loan_cob_job_data.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0038_add_reversal_data_to_loan_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0039_add_loan_account_locks.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0040_add_delinquency_tags_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0041_add_update_business_step_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0042_table_report_query_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0043_add_external_event_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0044_table_report_query_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0045_external_event_table_data_binary.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0046_external_event_table_schema_info.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0047_add_loan_delinquency_tags_business_step.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0048_rework_loan_account_locks.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0049_add_send_asynchronous_events_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0050_add_reverse_flag_disbursement_details.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0051_external_event_table_category_info.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0052_loan_transaction_chargeback.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0053_add_external_events_purge_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0054_additional_fields_loan_repayment_schedule.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0055_add_submitted_on_date_to_loan_charge.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0056_add_external_event_default_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0057_add_principal_adjustments_to_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0058_add_execute_inline_cob_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0059_add_spring_batch_loan_id_list_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0060_add_job_name_to_command_source.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0061_add_idempotency_key_to_command_source.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0062_add_fraud_attribute_to_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0063_add_permissions_for_external_event_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0064_refactor_loan_transaction_strategy.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0065_add_bypass_loan_write_transaction_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0066_delinquency_classification_chargeback.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0067_add_configurations_for_repayment_due_business_steps.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0068_loan_charge_adjustment.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0069_add_unique_constraint_for_reversal_external_id_of_loan_transactions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0070_add_event_configuration_for_delinquency_range_change_event.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0071_add_external_id_support_for_loan_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0072_add_result_and_status_to_command_source.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0073_add_result_status_code_to_command_source.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0074_add_last_cob_business_date_column_to_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0075_add_processed_commands_purge_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0076_add_loan_transaction_enum_values.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0077_add_overpaid_date_for_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0078_add_configuration_cob_bulk_event.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0079_add_charge_off_details_to_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0080_add_external_event_configuration_for_stayed_locked_loans_business_event.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0081_add_configuration_event_producer_batch_size.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0082_add_external_event_default_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0083_add_loan_transaction_enum_values.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0084_add_general_accounting_table_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0085_add_aggregate_root_id_external_events.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0086_add_cob_business_date_to_loan_account_locks.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0087_update_dashboard_table_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0088_drop_m_loan_transaction_version_column.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0089_add_update_loan_arrears_aging_business_step.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0090_add_report_export_s3_folder_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0091_modify_parameter_value_type_in_job_parameters_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0092_add_periodic_accrual_entries_business_step.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0093_update_general_accounting_table_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0094_add_external_event_default_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0095_add_delinquency_and_arrears_display_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0096_modify_created_and_sent_at_date_external_events.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0097_update_accounting_summary_table_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0098_update_transaction_summary_table_report.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0099_add_accrual_transaction_external_event_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0100_new_repayment_strategy.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0101_update_transaction_summary_table_report.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0102_add_external_event_for_loan_reschedule.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0103_modify_parameter_json_column_custom_job_parameters.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0104_loan_product_add_repayment_overdue_days_config.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0105_add_indices_loan_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0106_new_repayment_strategy.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0107_add_configuration_charges_accrual_date.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0108_precondition_check_cob_loan_account_lock.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0109_spring_batch_5_upgrade.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0110_trial_balance_summary_with_asset_owner.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0111_transaction_summary_with_asset_owner.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0112_transaction_summary_with_asset_owner_change_report_sql.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0113_transaction_summary_with_asset_owner_report_sql_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0114_create_cob_indices.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0115_create_index_from_loan_transaction_id.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0116_add_configuration_asset_externalization_of_non_active_loans.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0117_set_datetime_precision.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0118_add_submitted_on_date_to_savings_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0119_add_loan_product_down_payment_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0120_transaction_summary_with_asset_owner_report_typo_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0121_transaction_summary_with_asset_owner_report_typo_fix_2.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0122_add_batch_job_execution_params_index.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0123_add_is_down_payment_to_repayment_schedule.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0124_transaction_summary_with_asset_owner_report_typo_fix_3.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0125_transaction_summary_with_asset_owner_report_chargeoff_reason.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0126_add_loan_product_installment_level_delinquency.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0127_client_name_length.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0128_savings_audit.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0129_transaction_summary_with_asset_owner_report_overpaid_amount.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0130_add_create_delinquency_action_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0131_add_configuration_maker_checker.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0132_add_configuration_loan_next_repayment_date_calculation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0133_transaction_summary_with_asset_owner_report_recovery_repayments_chargeoff_reason.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0134_transaction_summary_with_asset_owner_report_down_payment_amount_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0135_add_external_event_for_loan_reaging.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0136_loan_reaging_parameters.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0137_add_external_event_for_loan_reamortization.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0138_add_external_event_for_loan_reaging_reamortization_2.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0139_add_disburse_without_auto_payment_command.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0140_trial_balance_with_asset_transfer_update.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0141_add_interest_payment_waiver_transaction_type.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0142_add_accrual_activity_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0143_add_accrual_activity_posting_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0144_transaction_summary_with_asset_owner_report_unc_allocation_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0145_job_short_name.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0146_add_final_constraints.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0147_enable_payment_hub_integration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0148_transaction_summary_with_asset_owner_report_performance_improvement.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0149_update_global_configuration_names.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0150_transaction_summary_with_asset_owner_report_interest_waiver_interest_refund_added.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0151_interest_refund_business_events.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0152_update_password_validation_policy.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0153_add_charge_off_reason_id_to_acc_product_mapping.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0154_add_interest_refund_to_r_enum_value.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0155_add_configuration_enable_immediate_charge_accrual_post_maturity.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0156_add_disallow_interest_calc_on_past_due_field.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0157_create_index_m_loan_transaction_relation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0158_create_acc_gl_journal_entry_annual_summary.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0159_trial_balance_summary_with_asset_owner_year_end_summary.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0160_add_acc_product_mapping_product_id_index.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0161_add_loan_external_id_to_commands.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0162_add_additional_audit_fields_to_term_variations.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0163_transaction_summary_with_asset_owner_report_accrual_adj_merged_with_accrual.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0164_transaction_summary_with_asset_owner_report_accrual_adj_report_separately_and_exclude_accrual_activity.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0165_add_credited_interest_to_instalment.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0166_transaction_summary_with_asset_owner_report_charge_adjustment_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0167_create_m_calendar_instance_index.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0168_transaction_summary_with_asset_owner_report_add_active_intermediate_filtering.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0169_add_missing_permissions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0170_days_in_year_custom_strategy.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0171_loan_capitalized_income.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0172_create_loan_capitalized_income_balance.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0173_user_change_pwd.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0174_loan_product_add_capitalized_income_type.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0175_add_fk_acc_product_mapping.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0176_add_capitalized_income_amortization_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0177_acc_journal_entry_index.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0178_add_principal_from_capitalized_income_to_loan_summary.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0179_add_capitalized_income_adjustment_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0180_add_version_field_to_loan_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0181_add_capitalized_income_amortization_adjustment_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0182_transaction_summary_with_asset_owner_report_fix_charge_reason_and_add_buyback_intermediate.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0183_add_LoanCapitalizedIncomeTransactionCreatedBusinessEvent.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0184_add_document_event_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0185_loan_buy_down_fee.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0186_add_buy_down_fee_to_loan_product.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0187_add_Loan_modified_and_withdrawn_event_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0188_create_loan_buy_down_fee_balance.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0189_add_loan_buydown_fee_event.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0190_buy_down_fee_amortization.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0191_add_LoanApprovedAmountChangedBusinessEvent.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0192_create_loan_approved_amount_history.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0193_add_column_ip.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0194_fix_missing_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0195_create_loan_amortization_allocation_mapping.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0196_add_deleted_and_closed_to_buy_down_fee_balance.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0197_add_deleted_and_closed_to_capitalized_income_balance.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0198_add_classification_id_to_acc_product_mapping.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0199_write_off_reason_mapping_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0200_add_journal_entry_aggregation_tables.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0201_add_journal_entry_aggregation_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0202_trial_balance_summary_with_asset_owner_journal_entry_aggregation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0203_transaction_summary_with_asset_owner_report_with_capitalized_income.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0204_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_buybacks.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0205_add_read_familymembers_permission.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0206_transaction_summary_with_asset_owner_classification_name_bug_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0207_add_allow_full_term_for_tranche.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0208_trial_balance_summary_with_asset_owner_journal_entry_aggregation_fix.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0209_transaction_summary_with_asset_owner_and_from_asset_owner_id_for_asset_sales.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0210_add_configuration_password_reuse_check_history_count.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0211_trial_balance_summary_fix_external_owners_and_aggregation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0212_add_force_password_reset_config.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0213_transaction_summary_adding_originators.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0214_trial_balance_summary_adding_originators.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0215_transaction_summary_reports_add_buydown_fee_types.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0216_add_unique_constraint_sms_campaign_name.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0217_force_withdrawal_configs.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0218_standardize_character_set_and_collation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0219_remove_self_service_feature.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0220_add_login_retry_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0221_transaction_summary_reports_fix_after_originator_details.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0222_transaction_summary_reports_fix_after_originator_details.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0223_trial_balance_summary_rename_originators_column.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0224_add_allow_cash_and_non_cash_accrual_config.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0225_add_originator_external_ids_to_aggregation_summary.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0226_trial_balance_summary_fix_originator_join_conditions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0227_postgresql_client_and_loan_trends_reports.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0228_add_configuration_block_transactions_on_closed_overpaid_loans.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0229_trial_balance_summary_fix_empty_space.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0230_add_forgot_password.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0231_remove_clientcharge_inactivate_permissions.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0232_add_repayment_start_date_to_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0233_backfill_repayment_start_date_type_on_loan.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0234_add_missing_processing_result_enum_values.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0235_transaction_summary_reports_buydown_fee_allocation.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0236_transaction_summary_reports_fix_for_cap_income_amortization_duplicates.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0237_trial_balance_summary_report_update_originator_inline_join.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0238_transaction_summary_report_update_originator_inline_join.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0239_add_retained_earning_job.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0240_add_retained_earning_global_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0241_set_datetime_precision.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_fix_group_summary_report_parameters.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0242_update_m_tellers_unique_key.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0243_add_client_lifecycle_event_configuration.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0243_remove_mix_module.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0244_add_payment_detail_to_account_transfer_transaction.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0245_standardize_email_address_column_length.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0246_drop_request_audit_table.xml
./fineract-provider/src/main/resources/db/changelog/tenant/parts/0247_add_payment_detail_search_indexes.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/changelog-tenant-store.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/initial-switch-changelog-tenant-store.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0001_initial_schema.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0002_initial_data.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0003_reset_postgresql_sequences.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0004_readonly_database_connection.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0005_jdbc_connection_string.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0006_drop_retry_parameter_columns.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0007_encrypt_existing_tenant_passwords.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0007_x_extend_tenant_ro_passwords.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0008_encrypt_existing_ro_tenant_passwords.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0009_set_and_encrypt_ro_if_not_exists.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0010_set_datetime_precision.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0011_standardize_character_set_and_collation.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/parts/0012_m_tenant_oidc_config.xml
./fineract-provider/src/main/resources/db/changelog/tenant-store/upgrades/0000_upgrade_to_1.6.xml
./fineract-provider/src/main/resources/db/changelog/tenant/upgrades/0000_upgrade_to_1.5.xml
./fineract-provider/src/main/resources/db/changelog/tenant/upgrades/0000_upgrade_to_1.6.xml
./fineract-provider/src/main/resources/ESAPI.properties
./fineract-provider/src/main/resources/logback-spring.xml
./fineract-provider/src/main/resources/messages_de.properties
./fineract-provider/src/main/resources/messages.properties
./fineract-provider/src/main/resources/META-INF/orm.xml
./fineract-provider/src/main/resources/validation.properties
./fineract-provider/src/main/webapp/WEB-INF/web.xml
./fineract-provider/src/test/resources/application-test.properties
./fineract-provider/src/test/resources/cucumber.properties
./fineract-provider/src/test/resources/logback.xml
./fineract-provider/src/test/resources/results/xbrl.xml
./fineract-rates/src/main/resources/jpa/rates/db/changelog/tenant/module/rates/module-changelog-master.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/module-changelog-master.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/parts/2001_add_savings_accrual_job.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/parts/2002_add_savings_accrual_permission.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/parts/2003_add_accrued_till_date_to_savings_account.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/parts/2004_add_savings_account_cob_infrastructure.xml
./fineract-savings/src/main/resources/db/changelog/tenant/module/savings/parts/parts/2005_add_external_id_to_savings_transaction.xml
./fineract-validation/src/main/resources/ValidationMessages.properties
./fineract-war/setenv.sh
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/module-changelog-master.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0001_loan_product.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0002_wc_loan_schema.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0003_working_capital_loan_cob.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0004_extend_working_capital_loan_entity.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0005_alter_wc_loan_add_columns.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0006_wc_loan_disbursement_details.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0007_drop_flat_percentage_amount.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0008_delinquency_for_working_capital_loans.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0009_wc_loan_amortization_model.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0010_loan_account_permissions.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0011_wc_loan_transaction.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0012_wc_loan_disbursement_permissions.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0013_add_delinquency_grace_days_to_wc_loan.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0014_delinquency_range_schedule.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0015_wc_loan_delinquency_action.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0016_configurable_attributes_not_null.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0017_wc_loan_breach_management.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0018_wc_loan_discount_permissions.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0019_wc_loan_product_accounting.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0020_wc_loan_transaction_external_events.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0021_wc_loan_disbursement_classification_code.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0022_wc_breach_name.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0023_wc_loan_delinquency_action_reschedule.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0024_wc_loan_delinquincy_service.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0025_breach_schedule.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0026_wc_loan_repayment_classification_code.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0027_wc_loan_repayment_transaction_external_events.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0028_create_wc_delinquency_and_breach_configuration_tables.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0029_drop_legacy_wc_configuration_tables.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0030_wc_loan_credit_balance_refund_classification_code.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0031_wc_loan_credit_balance_refund_external_events.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0032_wc_loan_balance_overpayment_amount.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0033_wc_near_breach_configuration.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0034_wc_loan_discount_transaction.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0035_wc_loan_discount_proposed_approved.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0036_wc_loan_period_payment_rate_change.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0037_wc_near_breach_evaluation.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0038_discount_fee_amortization_business_step.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0039_wc_loan_rework.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0040_wc_loan_discount_adjustment_transaction.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0041_wc_loan_discount_fee_classification_code.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0042_wc_loan_charge.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0043_wc_breach_grace_days.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0044_wc_loan_charge_adjustment.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0045_wc_loan_breach_action.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0046_wc_loan_breach_action_reschedule.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0047_wc_loan_near_breach_action.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0048_rename_wc_accounting_type_cash_based_to_acc_def_rev_am.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0049_wc_loan_breach_reset.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0050_wc_loan_breach_disable.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0051_wc_delinquency_range_schedule_base_expected_amount.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0052_wc_loan_balance_breach_pastdue_amount.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0053_wc_loan_breach_reset_history_drop.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0054_wc_loan_delinquency_reset.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0055_wc_loan_charge_accrual_business_step.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0056_wc_loan_delinquency_disable.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0057_wc_loan_delinquency_reset_start_new_period.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0058_wc_breach_start_type.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0059_wc_loan_balance_principal_adjustment.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0060_wc_loan_transaction_allocation_overpayment_portion.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0061_wc_breach_range_schedule_base_min_paym_amount.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0062_wc_loan_details_external_events.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0063_wc_loan_charge_off.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0064_wc_loan_charge_paid_by.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0065_wc_loan_add_fraud_attribute.xml
./fineract-working-capital-loan/src/main/resources/db/changelog/tenant/module/workingcapitalloan/parts/0066_wc_loan_breach_reset_restart_period.xml
./.github/actions/setup-and-build-fineract/action.yml
./.github/dependabot.yml
./.github/workflows/build-core.yml
./.github/workflows/build-cucumber.yml
./.github/workflows/build-docker.yml
./.github/workflows/build-documentation.yml
./.github/workflows/build-e2e-tests.yml
./.github/workflows/build-mariadb.yml
./.github/workflows/build-mysql.yml
./.github/workflows/build-postgresql.yml
./.github/workflows/build-progressive-loan.yml
./.github/workflows/build-quality-checks.yml
./.github/workflows/cleanup-artifacts.yml
./.github/workflows/full-build-ci.yml
./.github/workflows/liquibase-only-postgresql.yml
./.github/workflows/pr-title-check.yml
./.github/workflows/publish-dockerhub.yml
./.github/workflows/regression-safety-db-changes.yml
./.github/workflows/run-integration-test-sequentially-postgresql.yml
./.github/workflows/smoke-messaging.yml
./.github/workflows/sonarqube.yml
./.github/workflows/stale.yml
./.github/workflows/verify-api-backward-compatibility.yml
./.github/workflows/verify-commits.yml
./.github/workflows/verify-generated-client-api-method-compatibility.yml
./.github/workflows/verify-liquibase-backward-compatibility.yml
./.github/workflows/verify-liquibase-ddl-safety.yml
./.github/workflows/zizmor.yml
./gradle.properties
./gradle/wrapper/gradle-wrapper.properties
./integration-tests/src/test/resources/cucumber.properties
./integration-tests/src/test/resources/jsv-messages.properties
./integration-tests/src/test/resources/junit-platform.properties
./integration-tests/src/test/resources/logback.xml
./kubernetes/fineract-mifoscommunity-deployment.yml
./kubernetes/fineractmysql-configmap.yml
./kubernetes/fineractmysql-deployment.yml
./kubernetes/fineract-server-deployment.yml
./oauth2-tests/src/test/resources/cucumber.properties
./twofactor-tests/src/test/resources/cucumber.properties

================================================================
## SETENV FILES
================================================================
./fineract-war/setenv.sh

===== ./fineract-war/setenv.sh =====
#
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements. See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership. The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License. You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied. See the License for the
# specific language governing permissions and limitations
# under the License.
#

# NOTE: drop this file into your Tomcat bin folder and use it to tweak your configuration in a WAR deployment
export FINERACT_NODE_ID="1"
# NOTE: env vars prefixed "FINERACT_HIKARI_*" are used to configure the database connection pool
export FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME="org.mariadb.jdbc.Driver"
export FINERACT_HIKARI_JDBC_URL="jdbc:mariadb://fineractmysql:3306/fineract_tenants"
export FINERACT_HIKARI_USERNAME="root"
export FINERACT_HIKARI_PASSWORD=***REDACTED***
# ... following variables are optional; "application.properties" contains reasonable defaults (same as here)
export FINERACT_HIKARI_MINIMUM_IDLE="3"
export FINERACT_HIKARI_MAXIMUM_POOL_SIZE="10"
export FINERACT_HIKARI_IDLE_TIMEOUT="60000"
export FINERACT_HIKARI_CONNECTION_TIMEOUT="20000"
export FINERACT_HIKARI_TEST_QUERY="SELECT 1"
export FINERACT_HIKARI_AUTO_COMMIT="true"
export FINERACT_HIKARI_DS_PROPERTIES_CACHE_PREP_STMTS="true"
export FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SIZE="250"
export FINERACT_HIKARI_DS_PROPERTIES_PREP_STMT_CACHE_SQL_LIMIT="2048"
export FINERACT_HIKARI_DS_PROPERTIES_USE_SERVER_PREP_STMTS="true"
export FINERACT_HIKARI_DS_PROPERTIES_USE_LOCAL_SESSION_STATE="true"
export FINERACT_HIKARI_DS_PROPERTIES_REWRITE_BATCHED_STATEMENTS="true"
export FINERACT_HIKARI_DS_PROPERTIES_CACHE_RESULT_SET_METADATA="true"
export FINERACT_HIKARI_DS_PROPERTIES_CACHE_SERVER_CONFIGURATION="true"
export FINERACT_HIKARI_DS_PROPERTIES_ELIDE_SET_AUTO_COMMITS="true"
export FINERACT_HIKARI_DS_PROPERTIES_MAINTAIN_TIME_STATS="false"
export FINERACT_HIKARI_DS_PROPERTIES_LOG_SLOW_QUERIES="true"
export FINERACT_HIKARI_DS_PROPERTIES_DUMP_QUERIES_IN_EXCEPTION="true"
# NOTE: env vars prefixed "FINERACT_DEFAULT_TENANTDB_*" are used to create the default tenant database
export FINERACT_DEFAULT_TENANTDB_HOSTNAME="fineractmysql"
export FINERACT_DEFAULT_TENANTDB_PORT="3306"
export FINERACT_DEFAULT_TENANTDB_UID="root"
export FINERACT_DEFAULT_TENANTDB_PWD=***REDACTED***
export FINERACT_DEFAULT_TENANTDB_CONN_PARAMS=""
export FINERACT_DEFAULT_TENANTDB_TIMEZONE="Asia/Kolkata"
export FINERACT_DEFAULT_TENANTDB_IDENTIFIER="default"
export FINERACT_DEFAULT_TENANTDB_NAME="fineract_default"
export FINERACT_DEFAULT_TENANTDB_DESCRIPTION="Default Demo Tenant"
export FINERACT_INSECURE_HTTP_CLIENT="true"

================================================================
## FINERACT IMAGE ENVIRONMENT
================================================================

$ docker exec fineract sh -c env | sort | grep -Ei "FINERACT|HIKARI|TENANT|JDBC|DATABASE|DATASOURCE|SPRING"
Error response from daemon: container 3eacd3cf56a23f9629c1b7805f96c1e4f51afaddf9ceaec07677d986113877a1 is not running

================================================================
## FINERACT PROCESS TREE
================================================================

$ docker exec fineract ps aux
Error response from daemon: container 3eacd3cf56a23f9629c1b7805f96c1e4f51afaddf9ceaec07677d986113877a1 is not running

================================================================
## GIT STATE
================================================================

$ git status --short
 M docker-compose.yml
?? audit-fineract-20260816_101006/
?? docker-compose.yml.mariadb-backup
?? fineract-audit.sh
?? fix-fineract.sh

$ git branch -vv
* develop 106a694eb [origin/develop] Merge pull request #6232

$ git log -1 --stat
commit 106a694eb4f1bb76f380214f68dc14f6c2ad315a
Merge: 70f1afddb b399d9424
Author: Adam Saghy <adamsaghy@gmail.com>
Date:   Thu Aug 13 19:48:16 2026 +0200

    Merge pull request #6232
    
    FINERACT-2455: Add support for payment rate modification with effective date instead of business date

$ git rev-parse HEAD
106a694eb4f1bb76f380214f68dc14f6c2ad315a

================================================================
## GIT REMOTE
================================================================

$ git remote -v
origin	https://github.com/apache/fineract.git (fetch)
origin	https://github.com/apache/fineract.git (push)

================================================================
## IMPORTANT FILE HASHES
================================================================
4dec8e6161de7afc8bd41a85018dbb6434747661b4d547c08b09b017a5f68ccf  docker-compose.yml
ab9d54f81cd43b4ed3ad15d4b6e84a8d4bb09c9d3d7be6c097b7b3ae98863a62  docker-compose.yml.mariadb-backup
f22febdd0be7e70c49b46b3b7cb6c89901e33945708fbf44e9e8c94f1042ee82  fineract-war/setenv.sh
58e8971e06fe492da5cf3bb1bfb739f8c5783b61902a1cec24f06d432cab2c8d  settings.gradle
ec878582fbe44b3bba5edc54c60c5a239498921e9086b4daf62be87fa5c0c091  build.gradle
85a415367a62858edbfd9bc96049c5918e44c57f34865819f21a247bb4f79ac6  gradle.properties

================================================================
## COMPOSE NORMALIZED CONFIG HASH
================================================================
f84141a5777a831cc6acf2e6f6e74fabfba22f46d23ae5eaea89043450dbe038  /tmp/fineract-compose-normalized.1399318

================================================================
## IMAGE DIGEST
================================================================
["apache/fineract@sha256:a8585c0e772c66da69a87cd636f20931f362b451662e767c2d0b2f6c71b892a4"]

================================================================
## DATABASE IMAGE DIGEST
================================================================
["postgres@sha256:e38411452a464af89e5adadb8d223bf53b898d47d6ef918b2d58c08707350449"]

================================================================
## CONTAINER TIMELINE
================================================================

$ docker inspect fineract --format 
Created={{.Created}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}


Created=2026-08-16T03:33:18.481562644Z
Started=2026-08-16T03:33:19.293746772Z
Finished=2026-08-16T03:33:32.145001503Z
RestartCount=0


$ docker inspect fineract-db --format 
Created={{.Created}}
Started={{.State.StartedAt}}
Finished={{.State.FinishedAt}}
RestartCount={{.RestartCount}}


Created=2026-08-16T03:28:10.977878297Z
Started=2026-08-16T03:28:11.288243203Z
Finished=0001-01-01T00:00:00Z
RestartCount=0


================================================================
## DOCKER EVENTS - RECENT
================================================================

$ docker events --since 30m --until 0s --filter container=fineract
2026-08-16T10:08:23.049450939+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=8ad330d2b60705841f4e847454e5ad7a4f53f0806ba413f77cefea263de0b894, image=postgres:17, name=fineract-db)
2026-08-16T10:08:23.049479208+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=8ad330d2b60705841f4e847454e5ad7a4f53f0806ba413f77cefea263de0b894, image=postgres:17, name=fineract-db)
2026-08-16T10:08:23.148982103+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=8ad330d2b60705841f4e847454e5ad7a4f53f0806ba413f77cefea263de0b894, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:28.149297077+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=e71eea33b97ba9427bde6d8d4b0d01aff7f474188f1228caff1bf85f280fb57d, image=postgres:17, name=fineract-db)
2026-08-16T10:08:28.149315956+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=e71eea33b97ba9427bde6d8d4b0d01aff7f474188f1228caff1bf85f280fb57d, image=postgres:17, name=fineract-db)
2026-08-16T10:08:28.233043642+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=e71eea33b97ba9427bde6d8d4b0d01aff7f474188f1228caff1bf85f280fb57d, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:33.233326365+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=50e2af26431639352fae19c8c153ab1ef21661ca6a45f0e603a3a90eb549481c, image=postgres:17, name=fineract-db)
2026-08-16T10:08:33.233340201+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=50e2af26431639352fae19c8c153ab1ef21661ca6a45f0e603a3a90eb549481c, image=postgres:17, name=fineract-db)
2026-08-16T10:08:33.324592324+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=50e2af26431639352fae19c8c153ab1ef21661ca6a45f0e603a3a90eb549481c, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:38.325168598+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=9212adb85f2ef3ed5c93284bb641fc4b7c1d0a1ab6f4352a24a684ebdd190874, image=postgres:17, name=fineract-db)
2026-08-16T10:08:38.325217661+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=9212adb85f2ef3ed5c93284bb641fc4b7c1d0a1ab6f4352a24a684ebdd190874, image=postgres:17, name=fineract-db)
2026-08-16T10:08:38.414586550+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=9212adb85f2ef3ed5c93284bb641fc4b7c1d0a1ab6f4352a24a684ebdd190874, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:43.415268344+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=fb990eacbb4b043b2e6175fc35ad4a7c0d00f1762eb4b0a673704980ccfdada2, image=postgres:17, name=fineract-db)
2026-08-16T10:08:43.415293438+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=fb990eacbb4b043b2e6175fc35ad4a7c0d00f1762eb4b0a673704980ccfdada2, image=postgres:17, name=fineract-db)
2026-08-16T10:08:43.498417850+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=fb990eacbb4b043b2e6175fc35ad4a7c0d00f1762eb4b0a673704980ccfdada2, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:48.499695504+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=704e052d778670d2c954185ed0c086c4292889a860f7be87100c40bf086fc4f6, image=postgres:17, name=fineract-db)
2026-08-16T10:08:48.499725759+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=704e052d778670d2c954185ed0c086c4292889a860f7be87100c40bf086fc4f6, image=postgres:17, name=fineract-db)
2026-08-16T10:08:48.579024009+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=704e052d778670d2c954185ed0c086c4292889a860f7be87100c40bf086fc4f6, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:53.579500932+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=93892e66007ca1ef00501b42dcc40527c74e63c4721692c3c7ba96ba4a19a5c1, image=postgres:17, name=fineract-db)
2026-08-16T10:08:53.579524830+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=93892e66007ca1ef00501b42dcc40527c74e63c4721692c3c7ba96ba4a19a5c1, image=postgres:17, name=fineract-db)
2026-08-16T10:08:53.667267784+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=93892e66007ca1ef00501b42dcc40527c74e63c4721692c3c7ba96ba4a19a5c1, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:08:58.667964406+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0aedd7486e622b9db542b3d7ebd12fd67b13bd10f5d6cefb109b46ce07d11ce2, image=postgres:17, name=fineract-db)
2026-08-16T10:08:58.668001255+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0aedd7486e622b9db542b3d7ebd12fd67b13bd10f5d6cefb109b46ce07d11ce2, image=postgres:17, name=fineract-db)
2026-08-16T10:08:58.763694714+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0aedd7486e622b9db542b3d7ebd12fd67b13bd10f5d6cefb109b46ce07d11ce2, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:03.765285057+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f34520db1d0f26eb8c70198ae1926b2436a4c6417b44fa5d58629eb6bcce29cf, image=postgres:17, name=fineract-db)
2026-08-16T10:09:03.765315372+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f34520db1d0f26eb8c70198ae1926b2436a4c6417b44fa5d58629eb6bcce29cf, image=postgres:17, name=fineract-db)
2026-08-16T10:09:03.844489852+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f34520db1d0f26eb8c70198ae1926b2436a4c6417b44fa5d58629eb6bcce29cf, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:08.845835612+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ea166e3acb24f2625b60617ec4a49826e4cb3a24322ad6711830af7d2f91d11f, image=postgres:17, name=fineract-db)
2026-08-16T10:09:08.845871296+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ea166e3acb24f2625b60617ec4a49826e4cb3a24322ad6711830af7d2f91d11f, image=postgres:17, name=fineract-db)
2026-08-16T10:09:08.942939048+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ea166e3acb24f2625b60617ec4a49826e4cb3a24322ad6711830af7d2f91d11f, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:13.943545536+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=37c80ae860be9c00a4a59c417e0a28c07705e2f3933e9780c7d58a8699f523f9, image=postgres:17, name=fineract-db)
2026-08-16T10:09:13.943567102+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=37c80ae860be9c00a4a59c417e0a28c07705e2f3933e9780c7d58a8699f523f9, image=postgres:17, name=fineract-db)
2026-08-16T10:09:14.020338961+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=37c80ae860be9c00a4a59c417e0a28c07705e2f3933e9780c7d58a8699f523f9, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:19.020657762+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=5b1e7dc4f73da607f863ca5ff3735f6cb389b246a6c55eb7395c01d4dcf4e710, image=postgres:17, name=fineract-db)
2026-08-16T10:09:19.020683427+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=5b1e7dc4f73da607f863ca5ff3735f6cb389b246a6c55eb7395c01d4dcf4e710, image=postgres:17, name=fineract-db)
2026-08-16T10:09:19.108547797+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=5b1e7dc4f73da607f863ca5ff3735f6cb389b246a6c55eb7395c01d4dcf4e710, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:24.110347819+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c72ff218ddf52c78f4ee158a70ffa9001e4d758fb556509547f67d681509c130, image=postgres:17, name=fineract-db)
2026-08-16T10:09:24.110355529+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c72ff218ddf52c78f4ee158a70ffa9001e4d758fb556509547f67d681509c130, image=postgres:17, name=fineract-db)
2026-08-16T10:09:24.194212849+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c72ff218ddf52c78f4ee158a70ffa9001e4d758fb556509547f67d681509c130, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:29.194746757+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=80a960e5afc444fd138a37d79e3f6f90da8f4969c53b349a0d65f5ddc777962a, image=postgres:17, name=fineract-db)
2026-08-16T10:09:29.194770927+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=80a960e5afc444fd138a37d79e3f6f90da8f4969c53b349a0d65f5ddc777962a, image=postgres:17, name=fineract-db)
2026-08-16T10:09:29.292611561+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=80a960e5afc444fd138a37d79e3f6f90da8f4969c53b349a0d65f5ddc777962a, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:34.294151223+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=2d3ec0e5f1c0360a71f561055f6c96ec8439895e685b2dba7fb9748d7d6966e2, image=postgres:17, name=fineract-db)
2026-08-16T10:09:34.294169179+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=2d3ec0e5f1c0360a71f561055f6c96ec8439895e685b2dba7fb9748d7d6966e2, image=postgres:17, name=fineract-db)
2026-08-16T10:09:34.380818010+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=2d3ec0e5f1c0360a71f561055f6c96ec8439895e685b2dba7fb9748d7d6966e2, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:39.381622341+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=78dc2cf964528e84d9a4cc5201d105f8eb8055ddae3dd1ead48c685d632bfea1, image=postgres:17, name=fineract-db)
2026-08-16T10:09:39.381647273+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=78dc2cf964528e84d9a4cc5201d105f8eb8055ddae3dd1ead48c685d632bfea1, image=postgres:17, name=fineract-db)
2026-08-16T10:09:39.465061249+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=78dc2cf964528e84d9a4cc5201d105f8eb8055ddae3dd1ead48c685d632bfea1, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:44.466135379+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=789bf7c8e2a3fe8aa0d2bbe5856b05490aec83eacdd14edaa0fc1eae1e928914, image=postgres:17, name=fineract-db)
2026-08-16T10:09:44.466171534+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=789bf7c8e2a3fe8aa0d2bbe5856b05490aec83eacdd14edaa0fc1eae1e928914, image=postgres:17, name=fineract-db)
2026-08-16T10:09:44.550830037+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=789bf7c8e2a3fe8aa0d2bbe5856b05490aec83eacdd14edaa0fc1eae1e928914, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:49.552116597+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0f1e2a7e0138fb5a657864eabd90b83115a994e88b77ad89866b280add060634, image=postgres:17, name=fineract-db)
2026-08-16T10:09:49.552137971+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0f1e2a7e0138fb5a657864eabd90b83115a994e88b77ad89866b280add060634, image=postgres:17, name=fineract-db)
2026-08-16T10:09:49.636588580+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0f1e2a7e0138fb5a657864eabd90b83115a994e88b77ad89866b280add060634, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:54.637512269+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=1bad7e0c041319b15632dbc41a54664dd054ba87086277ffcdbea22ccc7c63ad, image=postgres:17, name=fineract-db)
2026-08-16T10:09:54.637542655+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=1bad7e0c041319b15632dbc41a54664dd054ba87086277ffcdbea22ccc7c63ad, image=postgres:17, name=fineract-db)
2026-08-16T10:09:54.729512347+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=1bad7e0c041319b15632dbc41a54664dd054ba87086277ffcdbea22ccc7c63ad, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:09:59.730731845+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=3efaa7c114811195371cd938e190a3c2b92f665ff767bf46ee3fea1c0de8a900, image=postgres:17, name=fineract-db)
2026-08-16T10:09:59.730741111+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=3efaa7c114811195371cd938e190a3c2b92f665ff767bf46ee3fea1c0de8a900, image=postgres:17, name=fineract-db)
2026-08-16T10:09:59.837269541+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=3efaa7c114811195371cd938e190a3c2b92f665ff767bf46ee3fea1c0de8a900, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:04.837860926+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=76d2d278c3b0420649c8cec5c7a944718a172435d02979cd31806b77b7a2573d, image=postgres:17, name=fineract-db)
2026-08-16T10:10:04.837895926+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=76d2d278c3b0420649c8cec5c7a944718a172435d02979cd31806b77b7a2573d, image=postgres:17, name=fineract-db)
2026-08-16T10:10:04.928085241+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=76d2d278c3b0420649c8cec5c7a944718a172435d02979cd31806b77b7a2573d, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.031617127+02:00 container exec_create: psql -U postgres -d fineract_tenants -c SELECT version(); 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=d416867a940f8ccd08b583da61283712a1e1aba3784a3c9142a8fb9ff21f0a7c, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.031926837+02:00 container exec_start: psql -U postgres -d fineract_tenants -c SELECT version(); 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=d416867a940f8ccd08b583da61283712a1e1aba3784a3c9142a8fb9ff21f0a7c, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.112007915+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=d416867a940f8ccd08b583da61283712a1e1aba3784a3c9142a8fb9ff21f0a7c, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.127519576+02:00 container exec_create: psql -U postgres -d fineract_tenants -c SELECT current_database(), current_user, inet_server_addr(), inet_server_port(); 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0d86bedf672c1eb960e9308b54f0f25a2b1a1455200d2bddee9bca75331a97e8, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.127968290+02:00 container exec_start: psql -U postgres -d fineract_tenants -c SELECT current_database(), current_user, inet_server_addr(), inet_server_port(); 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0d86bedf672c1eb960e9308b54f0f25a2b1a1455200d2bddee9bca75331a97e8, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.187243066+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0d86bedf672c1eb960e9308b54f0f25a2b1a1455200d2bddee9bca75331a97e8, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.204546504+02:00 container exec_create: psql -U postgres -d postgres -c \l 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=31f849ead116c33c433f6ffe1a5a50f25d8e828e103d39ac0ecab8c8aa4a90f3, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.205367445+02:00 container exec_start: psql -U postgres -d postgres -c \l 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=31f849ead116c33c433f6ffe1a5a50f25d8e828e103d39ac0ecab8c8aa4a90f3, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.289644242+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=31f849ead116c33c433f6ffe1a5a50f25d8e828e103d39ac0ecab8c8aa4a90f3, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.306808997+02:00 container exec_create: psql -U postgres -d postgres -c \du 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0320a6ec0c325cf6cddd88b97c744a55ea25683efd2b1bd8e608b1f39aac198a, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.307202230+02:00 container exec_start: psql -U postgres -d postgres -c \du 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0320a6ec0c325cf6cddd88b97c744a55ea25683efd2b1bd8e608b1f39aac198a, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.404872340+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=0320a6ec0c325cf6cddd88b97c744a55ea25683efd2b1bd8e608b1f39aac198a, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.419774077+02:00 container exec_create: psql -U postgres -d fineract_tenants -c \dn 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f4ab4170ae949cf8c7eb4c1996498111da4f05d79b1f38dd5bdb73a66c9dc68c, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.420343766+02:00 container exec_start: psql -U postgres -d fineract_tenants -c \dn 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f4ab4170ae949cf8c7eb4c1996498111da4f05d79b1f38dd5bdb73a66c9dc68c, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.511659820+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=f4ab4170ae949cf8c7eb4c1996498111da4f05d79b1f38dd5bdb73a66c9dc68c, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.529257657+02:00 container exec_create: psql -U postgres -d fineract_tenants -c 
SELECT count(*)
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog','information_schema');
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ac029df57e87b08d2cad66be3d57df52d73724368269b0ab371a78fb281b3ec5, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.530287115+02:00 container exec_start: psql -U postgres -d fineract_tenants -c 
SELECT count(*)
FROM information_schema.tables
WHERE table_schema NOT IN ('pg_catalog','information_schema');
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ac029df57e87b08d2cad66be3d57df52d73724368269b0ab371a78fb281b3ec5, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.634418597+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=ac029df57e87b08d2cad66be3d57df52d73724368269b0ab371a78fb281b3ec5, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.649447315+02:00 container exec_create: psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%flyway%'
   OR lower(table_name) LIKE '%schema_history%';
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=245ddefab2e568ef4857d0e0320171590adfca6e8e77127bdfb091b7e721aa2f, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.650715079+02:00 container exec_start: psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%flyway%'
   OR lower(table_name) LIKE '%schema_history%';
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=245ddefab2e568ef4857d0e0320171590adfca6e8e77127bdfb091b7e721aa2f, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.750441038+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=245ddefab2e568ef4857d0e0320171590adfca6e8e77127bdfb091b7e721aa2f, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.768686004+02:00 container exec_create: psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%tenant%'
   OR lower(table_name) LIKE '%client%'
   OR lower(table_name) LIKE '%loan%'
   OR lower(table_name) LIKE '%user%'
ORDER BY table_schema, table_name;
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c584bdc58edd143455b5155cfde22c8322360b919e322b198a029733041125da, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.769657855+02:00 container exec_start: psql -U postgres -d fineract_tenants -c 
SELECT table_schema, table_name
FROM information_schema.tables
WHERE lower(table_name) LIKE '%tenant%'
   OR lower(table_name) LIKE '%client%'
   OR lower(table_name) LIKE '%loan%'
   OR lower(table_name) LIKE '%user%'
ORDER BY table_schema, table_name;
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c584bdc58edd143455b5155cfde22c8322360b919e322b198a029733041125da, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.861474792+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c584bdc58edd143455b5155cfde22c8322360b919e322b198a029733041125da, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.876200258+02:00 container exec_create: psql -U postgres -d fineract_tenants -c 
SELECT
    usename,
    application_name,
    client_addr,
    state,
    count(*)
FROM pg_stat_activity
GROUP BY usename, application_name, client_addr, state
ORDER BY usename, application_name;
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=30b74fcb3d1b22959dd836a796d71bc2b83cff5e2ed1da473e0cc80a1f16bce2, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.876573995+02:00 container exec_start: psql -U postgres -d fineract_tenants -c 
SELECT
    usename,
    application_name,
    client_addr,
    state,
    count(*)
FROM pg_stat_activity
GROUP BY usename, application_name, client_addr, state
ORDER BY usename, application_name;
 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=30b74fcb3d1b22959dd836a796d71bc2b83cff5e2ed1da473e0cc80a1f16bce2, image=postgres:17, name=fineract-db)
2026-08-16T10:10:08.976803333+02:00 container exec_die 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=30b74fcb3d1b22959dd836a796d71bc2b83cff5e2ed1da473e0cc80a1f16bce2, exitCode=0, image=postgres:17, name=fineract-db)
2026-08-16T10:10:09.929225562+02:00 container exec_create: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c0a4ce70b24bb613f6e0483346ab0d8ed717c98e3a8dcf3fc5ca9dd24999ce4e, image=postgres:17, name=fineract-db)
2026-08-16T10:10:09.929383950+02:00 container exec_start: /bin/sh -c pg_isready -U postgres -d fineract_tenants 6862836913c67c307c1adfeeef967f86d6458a15525f017f87654b88a943edaf (com.docker.compose.config-hash=884216621dff0d484a4350f0fba907b91480d2057931ad33f9182fcb107a53d2, com.docker.compose.container-number=1, com.docker.compose.depends_on=, com.docker.compose.image=sha256:4ad81f72475d54834d03eb3e643dbc2dcf85bfbe543a5480aa1436facf774632, com.docker.compose.oneoff=False, com.docker.compose.project=fineract, com.docker.compose.project.config_files=/home/alchimiste/banking_web3_stack/fineract/docker-compose.yml, com.docker.compose.project.working_dir=/home/alchimiste/banking_web3_stack/fineract, com.docker.compose.service=fineract-db, com.docker.compose.version=2.26.1, execID=c0a4ce70b24bb613f6e0483346ab0d8ed717c98e3a8dcf3fc5ca9dd24999ce4e, image=postgres:17, name=fineract-db)

================================================================
## AUTOMATED ANOMALY DETECTION
================================================================

[A1] Checking container existence...
OK: fineract exists
OK: fineract-db exists

[A2] Checking database health...
OK: PostgreSQL accepting connections

[A3] Checking Docker DNS...
CRITICAL: fineract cannot resolve fineract-db

[A4] Checking PostgreSQL driver configuration...
FINERACT_HIKARI_DRIVER_SOURCE_CLASS_NAME=org.postgresql.Driver
FINERACT_HIKARI_JDBC_URL=jdbc:postgresql://fineract-db:5432/fineract_tenants

[A5] Detecting legacy MariaDB configuration...
Repository files containing MariaDB configuration: 25

[A6] Detecting root references...
Potential root-user configuration references: 117

[A7] Checking current Git cleanliness...
WARNING: working tree contains modifications

[A8] Checking deterministic image identity...
Fineract image ID=sha256:bddc1ceac127c242d12c805f62a1606ee826fd477bbc1aa418875284cc050f16 Created=2026-08-14T16:04:56.935006279Z Digests=["apache/fineract@sha256:a8585c0e772c66da69a87cd636f20931f362b451662e767c2d0b2f6c71b892a4"]

[A9] Checking current Fineract database authentication failures...
2026-08-16 03:33:30.979 UTC [594] FATAL:  password authentication failed for user "root"

================================================================
## PRELIMINARY CLASSIFICATION
================================================================

This audit deliberately does NOT choose a remediation.

The investigation should classify the problem into one or more layers:

L1 = Host
L2 = Docker
L3 = Docker networking / DNS
L4 = PostgreSQL availability
L5 = PostgreSQL authentication
L6 = Fineract environment injection
L7 = Fineract configuration precedence
L8 = Fineract image / entrypoint behavior
L9 = Legacy MariaDB/MySQL configuration collision
L10 = Database schema / migration state
L11 = Application startup / Spring / Hikari
L12 = Repository inconsistency
L13 = Non-deterministic image/configuration state

Decision rule:

DO NOT remove Docker merely because Docker is involved.

If L2-L5 are healthy while L6-L9 are inconsistent,
the problem is most likely configuration precedence or
Fineract image/runtime behavior.

If Docker networking and PostgreSQL are healthy but Fineract
still authenticates as root, investigate configuration precedence,
entrypoint scripts, application defaults and image version.

Only consider abandoning Docker if the same application/runtime
configuration works reproducibly outside Docker and Docker itself
is demonstrated to be the source of the fault.


================================================================
AUDIT COMPLETE
================================================================

Report directory:
/home/alchimiste/banking_web3_stack/fineract/audit-fineract-20260816_101006

Main report:
/home/alchimiste/banking_web3_stack/fineract/audit-fineract-20260816_101006/REPORT.md

