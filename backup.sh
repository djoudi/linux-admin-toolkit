#!/usr/bin/env bash
set -euo pipefail
BACKUP_DIR="${BACKUP_DIR:-$HOME/backups/linux-admin-toolkit}"
mkdir -p "$BACKUP_DIR"
TS=$(date +%Y%m%d_%H%M%S)

echo "Creating basic configuration backup in $BACKUP_DIR"
sudo tar czf "$BACKUP_DIR/etc-backup-$TS.tar.gz" /etc 2>/dev/null || true
ls -lh "$BACKUP_DIR"
