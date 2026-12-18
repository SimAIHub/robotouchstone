#!/usr/bin/env bash
set -euo pipefail

sums="${1:-SHA256SUMS.txt}"

if [ ! -f "$sums" ]; then
  echo "Checksum file not found: $sums" >&2
  echo "Download SHA256SUMS.txt from the same GitHub Release as the artifact." >&2
  exit 1
fi

# Artifact paths inside the checksum file are relative to its own directory —
# resolve there so the script works no matter where it is invoked from.
cd "$(dirname "$sums")"
sha256sum --check "$(basename "$sums")"
