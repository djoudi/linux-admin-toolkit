#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

while true; do
clear
cat <<MENU
========================================
        Linux Admin Toolkit Menu
========================================
1) System health
2) System update
3) Monitoring
4) Security checks
5) Network tools
6) Docker tools
7) PostgreSQL tools
8) Backup tools
9) Logs
10) Cleanup
0) Exit
MENU
read -rp "Choose an option: " choice
case "$choice" in
  1) bash "$BASE_DIR/scripts/server-health.sh"; read -rp "Press Enter..." ;;
  2) bash "$BASE_DIR/update.sh"; read -rp "Press Enter..." ;;
  3) bash "$BASE_DIR/monitor.sh"; read -rp "Press Enter..." ;;
  4) bash "$BASE_DIR/security.sh"; read -rp "Press Enter..." ;;
  5) bash "$BASE_DIR/network-tools.sh"; read -rp "Press Enter..." ;;
  6) bash "$BASE_DIR/docker-tools.sh"; read -rp "Press Enter..." ;;
  7) bash "$BASE_DIR/postgres-tools.sh"; read -rp "Press Enter..." ;;
  8) bash "$BASE_DIR/backup.sh"; read -rp "Press Enter..." ;;
  9) bash "$BASE_DIR/logs.sh"; read -rp "Press Enter..." ;;
  10) bash "$BASE_DIR/cleanup.sh"; read -rp "Press Enter..." ;;
  0) exit 0 ;;
  *) echo "Invalid option"; sleep 1 ;;
esac
done
