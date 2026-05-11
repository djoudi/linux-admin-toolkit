#!/usr/bin/env bash
set -euo pipefail
echo "===== IP ADDRESSES ====="; ip -br a
echo "===== ROUTES ====="; ip route
echo "===== DNS ====="; resolvectl status 2>/dev/null || cat /etc/resolv.conf
echo "===== LISTENING PORTS ====="; sudo ss -tulpn
echo "===== PUBLIC IP ====="; curl -s ifconfig.me || true; echo
