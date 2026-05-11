#!/usr/bin/env bash
set -euo pipefail

TOOLS=(curl wget git vim nano htop btop iftop iotop nload ncdu tree jq tmux net-tools lsof unzip zip ca-certificates software-properties-common ufw fail2ban lynis)

echo "[+] Updating package index..."
sudo apt update

echo "[+] Installing recommended admin tools..."
sudo apt install -y "${TOOLS[@]}"

echo "[+] Installing aliases..."
if [ -f "$HOME/.bash_aliases" ]; then
    cp "$HOME/.bash_aliases" "$HOME/.bash_aliases.backup.$(date +%Y%m%d%H%M%S)"
fi
cat aliases.sh >> "$HOME/.bash_aliases"

if ! grep -q "source ~/.bash_aliases" "$HOME/.bashrc"; then
cat >> "$HOME/.bashrc" <<'BASHRC'

if [ -f ~/.bash_aliases ]; then
    source ~/.bash_aliases
fi
BASHRC
fi

chmod +x *.sh scripts/*.sh monitoring/*.sh || true

echo "[+] Installation completed. Run: source ~/.bashrc"
