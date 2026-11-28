#!/usr/bin/env bash
set -euo pipefail

REPO_SLUG="maochoa31415/grub-designer-hub"
DRY_RUN=0
VERSION=""
SOURCE_DIR=""

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=1
      ;;
    -h|--help)
      echo "Usage: $0 <version> [--dry-run] [source_dir]"
      exit 0
      ;;
    *)
      if [ -z "${VERSION}" ]; then
        VERSION="$arg"
      elif [ -z "${SOURCE_DIR}" ]; then
        SOURCE_DIR="$arg"
      else
        echo "ERROR: Unexpected argument: $arg" >&2
        exit 1
      fi
      ;;
  esac
done

if [ -z "${VERSION}" ]; then
  echo "Usage: $0 <version> [--dry-run] [source_dir]" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SOURCE_DIR="${SOURCE_DIR:-${REPO_ROOT}/../grub-designer/release}"
RELEASE_DIR="${REPO_ROOT}/releases/v${VERSION}"
NOTES_FILE="${RELEASE_DIR}/RELEASE_NOTES.md"
CHECKSUM_FILE="${RELEASE_DIR}/SHA256SUMS.txt"

if [ ! -s "${NOTES_FILE}" ]; then
  echo "ERROR: Release notes not found or empty: ${NOTES_FILE}" >&2
  exit 1
fi

if [ ! -s "${CHECKSUM_FILE}" ]; then
  echo "ERROR: Checksums file not found or empty: ${CHECKSUM_FILE}" >&2
  echo "Run ./scripts/prepare-release.sh ${VERSION} first." >&2
  exit 1
fi

ARTIFACTS=(
  "${SOURCE_DIR}/Grub Designer-${VERSION}.AppImage"
  "${SOURCE_DIR}/grub-designer_${VERSION}_amd64.deb"
  "${SOURCE_DIR}/Grub Designer Setup ${VERSION}.exe"
  "${SOURCE_DIR}/Grub Designer ${VERSION}.exe"
  "${SOURCE_DIR}/Grub Designer-${VERSION}-mac.zip"
  "${CHECKSUM_FILE}"
)

MISSING=0
for file in "${ARTIFACTS[@]}"; do
  if [ ! -s "${file}" ]; then
    echo "ERROR: Missing or empty asset: ${file}" >&2
    MISSING=1
  fi
done

if [ "${MISSING}" -ne 0 ]; then
  exit 1
fi

CMD=(
  gh release create "v${VERSION}"
  --repo "${REPO_SLUG}"
  --title "Grub Designer v${VERSION}"
  --notes-file "${NOTES_FILE}"
  "${ARTIFACTS[@]}"
)

if [ "${DRY_RUN}" -eq 1 ]; then
  echo "[DRY-RUN] Ready to publish release v${VERSION} to ${REPO_SLUG}"
  echo "[DRY-RUN] Assets (${#ARTIFACTS[@]}):"
  for file in "${ARTIFACTS[@]}"; do
    echo "  - ${file}"
  done
  echo "[DRY-RUN] Command:"
  printf '  %q' "${CMD[@]}"
  printf '\n'
  exit 0
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "ERROR: GitHub CLI (gh) is not installed." >&2
  exit 1
fi

gh auth status >/dev/null
"${CMD[@]}"
