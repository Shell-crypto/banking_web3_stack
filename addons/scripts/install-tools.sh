#!/usr/bin/env bash
# Installe, sans root, les CLI open source du plan AVANGARD dans ~/.local/bin.
#
# - versions épinglées (voir TOOLS ci-dessous) : on ne suit pas « latest » ;
# - empreinte SHA-256 vérifiée quand l'éditeur en publie une, sinon l'installation le signale ;
# - idempotent : un outil déjà installé à la bonne version est ignoré ;
# - téléchargements repris après une coupure, y compris après un redémarrage du script
#   (cache : ~/.cache/avangard-tools) ;
# - les outils qui n'ont de sens qu'avec un cluster Kubernetes sont installés à la demande (--k8s).
#
# Usage : install-tools.sh [outil…]     installe les outils nommés (sans argument : tous sauf --k8s)
#         install-tools.sh --k8s        installe aussi les outils réservés à un cluster
#         install-tools.sh --list       liste les outils, leur version épinglée et leur groupe
#         install-tools.sh --check      affiche la version réellement installée de chaque outil
set -euo pipefail

BIN="${AVANGARD_BIN:-$HOME/.local/bin}"
STATE="${XDG_STATE_HOME:-$HOME/.local/state}/avangard-tools"
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/avangard-tools"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$BIN" "$STATE" "$CACHE"

# nom | version | dépôt GitHub | fichier publié | fichier d'empreintes (- si aucun) | type | binaires | groupe
# Classés du plus léger au plus lourd : un réseau lent livre d'abord les outils les moins coûteux.
TOOLS='
nats-server|v2.15.3|nats-io/nats-server|nats-server-v2.15.3-linux-amd64.tar.gz|SHA256SUMS|tgz|nats-server|base
nats|v0.5.2|nats-io/natscli|nats-0.5.2-linux-amd64.zip|SHA256SUMS|zip|nats|base
restic|v0.20.0|restic/restic|restic_0.20.0_linux_amd64.bz2|SHA256SUMS|bz2|restic|base
kind|v0.33.0|kubernetes-sigs/kind|kind-linux-amd64|kind-linux-amd64.sha256sum|raw|kind|k8s
borg|1.4.5|borgbackup/borg|borg-linux-glibc235-x86_64-gh|-|raw|borg|base
k6|v2.4.0|grafana/k6|k6-v2.4.0-linux-amd64.tar.gz|k6-v2.4.0-checksums.txt|tgz|k6|base
cmctl|v2.6.2|cert-manager/cmctl|cmctl_linux_amd64|checksums.txt|raw|cmctl|k8s
opa|v1.23.0|open-policy-agent/opa|opa_linux_amd64_static|opa_linux_amd64_static.sha256|raw|opa|base
virtctl|v1.10.0|kubevirt/kubevirt|virtctl-v1.10.0-linux-amd64|-|raw|virtctl|k8s
bao|v2.7.3|openbao/openbao|openbao_2.7.3_linux_amd64.tar.gz|checksums.txt|tgz|bao|base
cilium|v0.20.3|cilium/cilium-cli|cilium-linux-amd64.tar.gz|cilium-linux-amd64.tar.gz.sha256sum|tgz|cilium|k8s
velero|v1.19.0|vmware-tanzu/velero|velero-v1.19.0-linux-amd64.tar.gz|CHECKSUM|tgz|velero|k8s
kyverno|v1.20.0|kyverno/kyverno|kyverno-cli_v1.20.0_linux_x86_64.tar.gz|checksums.txt|tgz|kyverno|base
clusterctl|v1.14.4|kubernetes-sigs/cluster-api|clusterctl-linux-amd64|-|raw|clusterctl|k8s
spire|v1.16.0|spiffe/spire|spire-1.16.0-linux-amd64-musl.tar.gz|spire-1.16.0-linux-amd64-musl_sha256sum.txt|tgz|spire-server spire-agent|base
cosign|v3.1.6|sigstore/cosign|cosign-linux-amd64|cosign_checksums.txt|raw|cosign|base
'

# commande donnant la version réellement installée (pour --check)
version_cmd() {
  case "$1" in
    opa) echo "opa version" ;;
    bao) echo "bao version" ;;
    nats-server) echo "nats-server --version" ;;
    nats) echo "nats --version" ;;
    cosign) echo "cosign version" ;;
    k6) echo "k6 version" ;;
    restic) echo "restic version" ;;
    kind) echo "kind version" ;;
    velero) echo "velero version --client-only" ;;
    cmctl) echo "cmctl version --client" ;;
    clusterctl) echo "clusterctl version -o short" ;;
    cilium) echo "cilium version --client" ;;
    kyverno) echo "kyverno version" ;;
    borg) echo "borg --version" ;;
    virtctl) echo "virtctl version --client" ;;
    spire) echo "spire-server --version" ;;
  esac
}

fetch() { curl -fL -sS --retry 15 --retry-delay 10 --retry-all-errors -C - -o "$2" "$1"; }

# verify <fichier> <url des empreintes> <nom du fichier publié>
verify() {
  local file="$1" url="$2" name="$3" sums want got
  sums="$TMP/sums.$RANDOM"
  fetch "$url" "$sums"
  want=$(grep -F "$name" "$sums" | grep -oE '[0-9a-f]{64}' | head -1 || true)
  [ -n "$want" ] || want=$(grep -oE '^[0-9a-f]{64}$' "$sums" | head -1 || true)
  [ -n "$want" ] || { echo "  ECHEC : empreinte introuvable pour $name" >&2; return 1; }
  got=$(sha256sum "$file" | cut -d' ' -f1)
  [ "$want" = "$got" ] || { echo "  ECHEC : empreinte invalide pour $name (attendu $want, obtenu $got)" >&2; return 1; }
}

install_one() {
  local name="$1" version="$2" repo="$3" asset="$4" sums="$5" kind="$6" bins="$7"
  if [ "$(cat "$STATE/$name" 2>/dev/null)" = "$version" ] && [ -x "$BIN/${bins%% *}" ]; then
    echo "• $name $version : déjà installé"; return 0
  fi
  echo "• $name $version : téléchargement de $asset"
  local base="https://github.com/$repo/releases/download/$version" dl="$CACHE/$asset"
  rm -rf "$TMP/x-$name"; mkdir -p "$TMP/x-$name"
  fetch "$base/$asset" "$dl"
  if [ "$sums" = "-" ]; then
    echo "  (l'éditeur ne publie pas d'empreinte pour ce fichier : intégrité non vérifiée)"
  else
    if ! verify "$dl" "$base/$sums" "$asset"; then rm -f "$dl"; return 1; fi
    echo "  empreinte SHA-256 vérifiée"
  fi
  case "$kind" in
    raw) install -m 0755 "$dl" "$BIN/$bins" ;;
    bz2) bunzip2 -c "$dl" > "$TMP/x-$name/bin"; install -m 0755 "$TMP/x-$name/bin" "$BIN/$bins" ;;
    tgz) tar -xzf "$dl" -C "$TMP/x-$name" ;;
    zip) python3 -m zipfile -e "$dl" "$TMP/x-$name" ;;
  esac
  if [ "$kind" = tgz ] || [ "$kind" = zip ]; then
    local b src
    for b in $bins; do
      src=$(find "$TMP/x-$name" -type f -name "$b" | head -1)
      [ -n "$src" ] || { echo "  ECHEC : binaire $b absent de l'archive" >&2; return 1; }
      install -m 0755 "$src" "$BIN/$b"
    done
  fi
  echo "$version" > "$STATE/$name"
  rm -rf "$dl" "$TMP/x-$name"
  echo "  installé dans $BIN"
}

# selected <nom> <groupe> <inclure k8s : 0|1> [filtre…]
# Sans filtre : tous les outils du groupe « base » (et « k8s » si demandé).
selected() {
  local n="$1" g="$2" k8s="$3" x
  shift 3
  if [ "$#" -gt 0 ]; then
    for x in "$@"; do [ "$x" = "$n" ] && return 0; done
    return 1
  fi
  [ "$g" = base ] || [ "$k8s" = 1 ]
}

with_k8s=0
args=()
for a in "$@"; do
  case "$a" in
    --list)
      echo "$TOOLS" | awk -F'|' 'NF>=8 {printf "%-12s %-9s %-6s %s\n", $1, $2, $8, $3}'; exit 0 ;;
    --check)
      echo "$TOOLS" | while IFS='|' read -r name version _ _ _ _ _ group; do
        [ -n "$name" ] || continue
        cmd=$(version_cmd "$name")
        out=$( (cd "$TMP" && $cmd 2>&1) | grep -m1 -E '[0-9]+\.[0-9]+' || echo "non installé")
        printf '%-12s attendu %-9s %-5s %s\n' "$name" "$version" "$group" "$out"
      done
      exit 0 ;;
    --k8s) with_k8s=1 ;;
    *) args+=("$a") ;;
  esac
done

failed=()
while IFS='|' read -r name version repo asset sums kind bins group; do
  [ -n "$name" ] || continue
  selected "$name" "$group" "$with_k8s" "${args[@]}" || continue
  install_one "$name" "$version" "$repo" "$asset" "$sums" "$kind" "$bins" || failed+=("$name")
done <<< "$TOOLS"

echo
if [ "${#failed[@]}" -gt 0 ]; then echo "Échecs : ${failed[*]}"; exit 1; fi
echo "Terminé. Vérification : $0 --check"
