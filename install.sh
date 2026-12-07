#!/usr/bin/env bash
set -euo pipefail

# Oxipod One-Line Installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | bash
# Optional environment variables / flags:
#   OXIPOD_HTTP=1 | --http              Enable optional oxipod-http remote server
#   OXIPOD_NO_EMULATORS=1 | --no-emulators  Skip installing emulator packages
#   OXIPOD_NO_DEV=1 | --no-dev          Skip installing Development Mode packages (Docker/SSH)
#   OXIPOD_DRY_RUN=1 | --dry-run        Inspect and plan without modifying the host
#   OXIPOD_SKIP_PACKAGES=1 | --skip-packages  Skip OS package manager installation
#   OXIPOD_VERSION=v0.1.0 | --version   Install a specific release tag (default: latest)

OXIPOD_REPO="${OXIPOD_REPO:-Oxipod/oxipod}"
OXIPOD_VERSION="${OXIPOD_VERSION:-latest}"
OXIPOD_BASE_URL="${OXIPOD_BASE_URL:-}"
TARGET_ROOT="/"

ENABLE_HTTP="${OXIPOD_HTTP:-0}"
NO_EMULATORS="${OXIPOD_NO_EMULATORS:-0}"
NO_DEV="${OXIPOD_NO_DEV:-0}"
DRY_RUN="${OXIPOD_DRY_RUN:-0}"
SKIP_PACKAGES="${OXIPOD_SKIP_PACKAGES:-0}"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --http) ENABLE_HTTP=1 ;;
    --no-emulators) NO_EMULATORS=1 ;;
    --no-dev) NO_DEV=1 ;;
    --dry-run) DRY_RUN=1 ;;
    --skip-packages) SKIP_PACKAGES=1 ;;
    --version)
      shift
      OXIPOD_VERSION="${1:?missing value for --version}"
      ;;
    --root)
      shift
      TARGET_ROOT="${1:?missing value for --root}"
      ;;
    -h|--help)
      cat <<'EOF'
Oxipod Universal Linux Installer

USAGE:
  curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | bash
  curl -fsSL https://raw.githubusercontent.com/Oxipod/oxipod/main/install.sh | bash -s -- [OPTIONS]

OPTIONS:
  --http             Install and enable the optional oxipod-http control server
  --no-emulators     Do not install emulator packages (RetroArch)
  --no-dev           Do not install Development Mode packages (Docker / OpenSSH)
  --dry-run          Print installation plan without writing files or installing packages
  --skip-packages    Write Oxipod binaries, configs, and init units without calling pkg manager
  --version <tag>    Install a specific GitHub release tag (default: latest)
  --root <dir>       Stage configs/binaries into <dir> instead of /
EOF
      exit 0
      ;;
    *)
      echo "error: unknown option '$1'" >&2
      exit 1
      ;;
  esac
  shift
done

OS="$(uname -s)"
if [ "$OS" != "Linux" ]; then
  echo "error: Oxipod supports Linux only (detected: $OS)" >&2
  exit 1
fi

ARCH="$(uname -m)"
case "$ARCH" in
  x86_64|amd64)
    TARGET="x86_64-unknown-linux-gnu"
    ;;
  aarch64|arm64)
    TARGET="aarch64-unknown-linux-gnu"
    ;;
  *)
    echo "error: unsupported CPU architecture '$ARCH' (expected x86_64 or aarch64)" >&2
    exit 1
    ;;
esac

for cmd in curl tar sha256sum; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "error: required tool '$cmd' is not installed" >&2
    exit 1
  fi
done

if [ -z "$OXIPOD_BASE_URL" ]; then
  if [ "$OXIPOD_VERSION" = "latest" ]; then
    OXIPOD_BASE_URL="https://github.com/${OXIPOD_REPO}/releases/latest/download"
  else
    OXIPOD_BASE_URL="https://github.com/${OXIPOD_REPO}/releases/download/${OXIPOD_VERSION}"
  fi
fi

SUDO=""
if [ "$(id -u)" -ne 0 ] && [ "$TARGET_ROOT" = "/" ] && [ "$DRY_RUN" != "1" ]; then
  if command -v sudo >/dev/null 2>&1; then
    SUDO="sudo"
  else
    echo "error: root privileges or sudo are required to install into /" >&2
    exit 1
  fi
fi

TMP_DIR="$(mktemp -d)"
cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

ARCHIVE="oxipod-${TARGET}.tar.gz"
echo "==> Downloading ${ARCHIVE} from ${OXIPOD_BASE_URL}..."
curl -fsSL "${OXIPOD_BASE_URL}/${ARCHIVE}" -o "${TMP_DIR}/${ARCHIVE}"
curl -fsSL "${OXIPOD_BASE_URL}/SHA256SUMS" -o "${TMP_DIR}/SHA256SUMS"

echo "==> Verifying SHA-256 checksum..."
(
  cd "$TMP_DIR"
  EXPECTED_SUM="$(grep " ${ARCHIVE}\$" SHA256SUMS || grep " \*${ARCHIVE}\$" SHA256SUMS || true)"
  if [ -z "$EXPECTED_SUM" ]; then
    echo "error: checksum entry for ${ARCHIVE} not found in SHA256SUMS" >&2
    exit 1
  fi
  printf '%s\n' "$EXPECTED_SUM" | sha256sum -c -
)

mkdir -p "${TMP_DIR}/bin"
tar -xzf "${TMP_DIR}/${ARCHIVE}" -C "${TMP_DIR}/bin"

INSTALLER_ARGS=()
[ "$ENABLE_HTTP" = "1" ] && INSTALLER_ARGS+=(--http)
[ "$NO_EMULATORS" = "1" ] && INSTALLER_ARGS+=(--no-emulators)
[ "$NO_DEV" = "1" ] && INSTALLER_ARGS+=(--no-dev)
[ "$SKIP_PACKAGES" = "1" ] && INSTALLER_ARGS+=(--skip-packages)
[ "$DRY_RUN" = "1" ] && INSTALLER_ARGS+=(--dry-run)

if [ "$DRY_RUN" = "1" ]; then
  echo "==> Running oxipod-installer (dry-run)..."
  "${TMP_DIR}/bin/oxipod-installer" install "${INSTALLER_ARGS[@]}"
  exit 0
fi

BIN_DIR="${TARGET_ROOT%/}/usr/local/bin"
echo "==> Installing Oxipod binaries to ${BIN_DIR}..."
$SUDO mkdir -p "$BIN_DIR"
for bin in "${TMP_DIR}/bin/"*; do
  if [ -f "$bin" ]; then
    $SUDO install -m 0755 "$bin" "${BIN_DIR}/$(basename "$bin")"
  fi
done

echo "==> Running oxipod-installer..."
$SUDO "${BIN_DIR}/oxipod-installer" install --root "$TARGET_ROOT" "${INSTALLER_ARGS[@]}"

cat <<EOF

==> Oxipod installation complete!
    Binaries: ${BIN_DIR}
    Config:   ${TARGET_ROOT%/}/etc/oxipod/

    Quick commands:
      oxipod-installer inspect
      oxipod-boot detect
      oxipod-boot status
      oxipod-boot switch gaming|dev
EOF
