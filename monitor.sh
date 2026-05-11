#!/usr/bin/env bash
set -euo pipefail
echo "===== UPTIME ====="; uptime
echo "===== MEMORY ====="; free -h
echo "===== DISK ====="; df -h
echo "===== TOP CPU ====="; ps aux --sort=-%cpu | head -10
echo "===== TOP MEMORY ====="; ps aux --sort=-%mem | head -10
echo "===== FAILED SERVICES ====="; systemctl --failed || true
