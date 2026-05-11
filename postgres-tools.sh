#!/usr/bin/env bash
set -euo pipefail
if ! command -v psql >/dev/null 2>&1; then
  echo "PostgreSQL client is not installed."
  exit 0
fi
echo "===== POSTGRESQL SERVICE ====="; sudo systemctl status postgresql --no-pager || true
echo "===== DATABASE LIST ====="; sudo -u postgres psql -c "\l" || true
echo "===== ACTIVE CONNECTIONS ====="; sudo -u postgres psql -c "SELECT datname, usename, client_addr, state FROM pg_stat_activity;" || true
