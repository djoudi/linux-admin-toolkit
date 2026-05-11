#!/usr/bin/env bash
set -euo pipefail
echo "===== SYSTEM JOURNAL ERRORS ====="
journalctl -p 3 -xb --no-pager | tail -100 || true
echo "===== AUTH LOG ====="
sudo tail -50 /var/log/auth.log 2>/dev/null || true
