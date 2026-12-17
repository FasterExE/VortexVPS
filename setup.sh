#!/usr/bin/env bash
# FasterExE | VortexVPS - local API key validation edition
# Keeps the repository layout and installs a compatibility view at /etc/vortex.
set -Eeuo pipefail

API_URL="http://127.0.0.1:81/api/v1/keys/validate"
REPO_URL="https://codeload.github.com/FasterExE/VortexVPS/tar.gz/refs/heads/main"
REPO_DIR="/opt/vortexvps"
SCPdir="/etc/vortex"
LOG_FILE="/var/log/vortexvps-install.log"

log() { printf '[%s] %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG_FILE"; }
die() { log "ERROR: $*"; printf '\n%s\n' "$*" >&2; exit 1; }

[[ ${EUID} -eq 0 ]] || die 'Run this installer as root: sudo -i'

mkdir -p "$(dirname "$LOG_FILE")"
: >> "$LOG_FILE"
chmod 600 "$LOG_FILE"
export DEBIAN_FRONTEND=noninteractive
export PATH="$PATH:/usr/sbin:/usr/local/sbin:/usr/local/bin:/usr/bin:/sbin:/bin"

log 'Installing/checking installer prerequisites...'
apt-get update -y
apt-get install -y curl wget python3 tar ca-certificates lsb-release pv lolcat figlet boxes cron ncurses-bin

for cmd in curl wget python3 tar; do
    command -v "$cmd" >/dev/null 2>&1 || die "$cmd is required but was not installed."
done

printf '\n========================================\n'
printf '       VortexVPS - API KEY CHECK bv2\n'
printf '========================================\n'
printf 'Enter your installation key (input hidden): '
IFS= read -r -s API_KEY
printf '\n'
[[ -n "$API_KEY" ]] || die 'No key was entered.'

log 'Checking key with the local validation API...'
API_RESPONSE="$(printf '%s' "$API_KEY" | python3 -c 'import json,sys; print(json.dumps({"key":sys.stdin.read()}))' | \
    curl --silent --show-error --fail --max-time 20 \
      -H 'Content-Type: application/json' \
      --data-binary @- "$API_URL")" || die 'Could not contact the local API at 127.0.0.1:81.'
unset API_KEY

if ! printf '%s' "$API_RESPONSE" | python3 -c 'import json,sys; d=json.load(sys.stdin); sys.exit(0 if d.get("valid") is True else 1)' ; then
    unset API_RESPONSE
    die 'Invalid, expired, or revoked installation key. No existing files were deleted.'
fi
unset API_RESPONSE
log 'API validation successful.'

# Download the public repository without flattening its Core/Resources/Addons structure.
TMP_DIR="$(mktemp -d /tmp/vortexvps.XXXXXX)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT
log 'Downloading VortexVPS repository (live progress)...'
printf '\n[DOWNLOAD] VortexVPS repository from GitHub\n'
curl --fail --location --progress-bar --show-error \
    --output "$TMP_DIR/repo.tar.gz" "$REPO_URL" || die 'Repository download failed.'
printf '\n'
log 'Repository download completed.'
mkdir -p "$TMP_DIR/extract"
tar -xzf "$TMP_DIR/repo.tar.gz" -C "$TMP_DIR/extract" --strip-components=1 || die 'Could not extract repository archive.'
[[ -d "$TMP_DIR/extract/Core" && -d "$TMP_DIR/extract/Resources" && -d "$TMP_DIR/extract/Addons" ]] || die 'Repository layout is missing Core, Resources, or Addons.'

# Replace only the managed application directory; preserve a timestamped backup.
if [[ -e "$REPO_DIR" ]]; then
    BACKUP="${REPO_DIR}.backup.$(date +%Y%m%d%H%M%S)"
    mv "$REPO_DIR" "$BACKUP"
    log "Previous repository backed up to $BACKUP"
fi
mv "$TMP_DIR/extract" "$REPO_DIR"

# Compatibility directory: legacy scripts expect flat /etc/vortex paths.
# Keep the canonical repository untouched under /opt/vortexvps.
mkdir -p "$SCPdir"
for item in "$REPO_DIR"/Resources/*; do
    [[ -e "$item" ]] || continue
    name="$(basename "$item")"
    [[ -e "$SCPdir/$name" || -L "$SCPdir/$name" ]] && rm -rf "$SCPdir/$name"
    ln -s "$item" "$SCPdir/$name"
done
for item in "$REPO_DIR"/Core/*; do
    [[ -e "$item" ]] || continue
    name="$(basename "$item")"
    target="$name"
    case "$name" in
        header) target="cabecalho" ;;
        menu_credits) target="menu_credito" ;;
    esac
    [[ -e "$SCPdir/$target" || -L "$SCPdir/$target" ]] && rm -rf "$SCPdir/$target"
    ln -s "$item" "$SCPdir/$target"
done
# Addons remain in the repository; expose them for scripts using legacy relative paths.
[[ -e "$SCPdir/Addons" || -L "$SCPdir/Addons" ]] && rm -rf "$SCPdir/Addons"
ln -s "$REPO_DIR/Addons" "$SCPdir/Addons"

# The old scripts source this message helper from the repository.
if [[ -f "$REPO_DIR/ui/msg" ]]; then
    # shellcheck disable=SC1091
    source "$REPO_DIR/ui/msg"
fi

# Retained legacy PAM configuration change, explicitly requested for the test VPS.
log 'Applying retained test-VPS PAM password configuration.'
apt-get update -y
apt-get install -y libpam-cracklib || true
cat > /etc/pam.d/common-password <<'PAM_EOF'
# Modulo @FasterExE
password [success=1 default=ignore] pam_unix.so obscure sha512
password requisite pam_deny.so
password required pam_permit.so
PAM_EOF
chmod +x /etc/pam.d/common-password

# Load the revised BaseInstall in this shell so its functions share SCPdir and environment.
BASE_INSTALL="$REPO_DIR/Addons/BaseInstall"
[[ -f "$BASE_INSTALL" ]] || die 'Addons/BaseInstall is missing from the downloaded repository.'
log 'Starting VortexVPS BaseInstall...'
set -- --finish
# shellcheck disable=SC1090
source "$BASE_INSTALL"

log 'VortexVPS installation routine completed.'
printf '\nRepository: %s\nCompatibility path: %s\nLog: %s\n' "$REPO_DIR" "$SCPdir" "$LOG_FILE"
