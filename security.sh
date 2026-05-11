#!/usr/bin/env bash
set -euo pipefail
echo "===== UFW STATUS ====="; sudo ufw status verbose || true
echo "===== FAIL2BAN STATUS ====="; sudo fail2ban-client status || true
echo "===== SSH FAILED LOGIN ATTEMPTS ====="; sudo grep "Failed password" /var/log/auth.log 2>/dev/null | tail -30 || true
echo "===== ACTIVE USERS ====="; w || true
echo "===== LAST LOGINS ====="; last -a | head -20 || true
echo "===== LISTENING PORTS ====="; sudo ss -tulpn || true
