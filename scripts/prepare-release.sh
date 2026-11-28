#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: $0 <version> [source_dir]" >&2
  echo "Example: $0 0.1.0 ../grub-designer/release" >&2
  exit 1
fi

VERSION="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SOURCE_DIR="${2:-${REPO_ROOT}/../grub-designer/release}"
OUT_DIR="${REPO_ROOT}/releases/v${VERSION}"
CHECKSUM_FILE="${OUT_DIR}/SHA256SUMS.txt"

if [ ! -d "${SOURCE_DIR}" ]; then
  echo "ERROR: Source release directory not found: ${SOURCE_DIR}" >&2
  exit 1
fi

ARTIFACTS=(
  "Grub Designer-${VERSION}.AppImage"
  "grub-designer_${VERSION}_amd64.deb"
  "Grub Designer Setup ${VERSION}.exe"
  "Grub Designer ${VERSION}.exe"
  "Grub Designer-${VERSION}-mac.zip"
)

MISSING=0
for file in "${ARTIFACTS[@]}"; do
  if [ ! -s "${SOURCE_DIR}/${file}" ]; then
    echo "ERROR: Missing or empty artifact: ${SOURCE_DIR}/${file}" >&2
    MISSING=1
  fi
done

if [ "${MISSING}" -ne 0 ]; then
  echo "Aborting: one or more required release artifacts are missing." >&2
  exit 1
fi

mkdir -p "${OUT_DIR}"

(
  cd "${SOURCE_DIR}"
  sha256sum "${ARTIFACTS[@]}" > "${CHECKSUM_FILE}"
)

echo "Generated ${CHECKSUM_FILE}:"
echo "---"
cat "${CHECKSUM_FILE}"
echo "---"
echo "Artifact sizes:"
(
  cd "${SOURCE_DIR}"
  ls -lh "${ARTIFACTS[@]}"
)
