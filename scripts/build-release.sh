#!/usr/bin/env bash
set -euo pipefail

# Builds stripped release binaries for all Oxipod daemons/tools and packages a release tarball.
# Usage: ./scripts/build-release.sh [target_triple]

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ARCH="$(uname -m)"
DEFAULT_TARGET="${ARCH}-unknown-linux-gnu"
TARGET="${1:-$DEFAULT_TARGET}"

OUT_DIR="${ROOT_DIR}/dist"
BIN_DIR="${OUT_DIR}/bin-${TARGET}"
mkdir -p "$BIN_DIR"

for repo in oxipod-sys oxipod-boot oxipod-wm oxipod-overlay oxipod-launcher oxipod-http oxipod-installer; do
  echo "==> Building ${repo} (--release, ${TARGET})..."
  cargo build --manifest-path "${ROOT_DIR}/repos/${repo}/Cargo.toml" --release --target "$TARGET" --bins
done

for bin in \
  "repos/oxipod-sys/target/${TARGET}/release/oxipod-sysd" \
  "repos/oxipod-boot/target/${TARGET}/release/oxipod-boot" \
  "repos/oxipod-wm/target/${TARGET}/release/oxipod-wm" \
  "repos/oxipod-overlay/target/${TARGET}/release/oxipod-overlayd" \
  "repos/oxipod-overlay/target/${TARGET}/release/oxipod-overlay" \
  "repos/oxipod-launcher/target/${TARGET}/release/oxipod-session" \
  "repos/oxipod-launcher/target/${TARGET}/release/oxipod-launcher" \
  "repos/oxipod-http/target/${TARGET}/release/oxipod-http" \
  "repos/oxipod-installer/target/${TARGET}/release/oxipod-installer"; do
  install -m 0755 "${ROOT_DIR}/${bin}" "${BIN_DIR}/"
done

ARCHIVE="oxipod-${TARGET}.tar.gz"
tar -C "$BIN_DIR" -czf "${OUT_DIR}/${ARCHIVE}" .
(cd "$OUT_DIR" && sha256sum "$ARCHIVE" > SHA256SUMS)
rm -rf "$BIN_DIR"

echo "==> Packaged ${OUT_DIR}/${ARCHIVE}"
cat "${OUT_DIR}/SHA256SUMS"
