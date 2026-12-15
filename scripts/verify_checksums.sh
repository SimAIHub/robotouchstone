#!/usr/bin/env bash
set -euo pipefail

sums="${1:-SHA256SUMS.txt}"

if [ ! -f "$sums" ]; then
  echo "Checksum file not found: $sums" >&2
  echo "Download SHA256SUMS.txt from the same GitHub Release as the artifact." >&2
  exit 1
fi

sha256sum --check "$sums"
