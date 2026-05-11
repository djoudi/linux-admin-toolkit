#!/usr/bin/env bash
set -euo pipefail
DOMAIN="${1:-}"
PORT="${2:-443}"
if [ -z "$DOMAIN" ]; then
  echo "Usage: $0 domain.com [port]"
  exit 1
fi

echo | openssl s_client -servername "$DOMAIN" -connect "$DOMAIN:$PORT" 2>/dev/null | openssl x509 -noout -subject -issuer -dates
