#!/usr/bin/env bash
set -euo pipefail

DB_NAME="${1:-}"
BACKUP_DIR="${BACKUP_DIR:-$HOME/backups/postgresql}"
TS=$(date +%Y%m%d_%H%M%S)

if [ -z "$DB_NAME" ]; then
  echo "Usage: $0 database_name"
  exit 1
fi

mkdir -p "$BACKUP_DIR"
sudo -u postgres pg_dump "$DB_NAME" | gzip > "$BACKUP_DIR/${DB_NAME}_${TS}.sql.gz"
echo "Backup created: $BACKUP_DIR/${DB_NAME}_${TS}.sql.gz"
