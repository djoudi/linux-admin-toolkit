#!/usr/bin/env bash
set -euo pipefail
THRESHOLD="${1:-80}"
USED=$(free | awk '/Mem:/ {printf("%.0f", $3/$2*100)}')
if [ "$USED" -ge "$THRESHOLD" ]; then
  echo "WARNING: RAM usage is ${USED}%"
else
  echo "OK: RAM usage is ${USED}%"
fi
