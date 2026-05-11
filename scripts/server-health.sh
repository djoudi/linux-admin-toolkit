#!/usr/bin/env bash
set -euo pipefail

echo "===== SERVER HEALTH REPORT ====="
echo "Date: $(date)"
echo

echo "===== HOSTNAME ====="
hostnamectl || hostname

echo "===== UPTIME ====="
uptime

echo "===== MEMORY ====="
free -h

echo "===== DISK USAGE ====="
df -h

echo "===== BLOCK DEVICES ====="
lsblk

echo "===== LOAD / CPU ====="
lscpu | sed -n '1,15p'

echo "===== TOP CPU PROCESSES ====="
ps aux --sort=-%cpu | head -10

echo "===== TOP MEMORY PROCESSES ====="
ps aux --sort=-%mem | head -10

echo "===== LISTENING PORTS ====="
sudo ss -tulpn || true

echo "===== FAILED SERVICES ====="
systemctl --failed || true
