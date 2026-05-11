#!/usr/bin/env bash
set -euo pipefail
sudo apt autoremove -y
sudo apt autoclean -y
sudo journalctl --vacuum-time=7d
