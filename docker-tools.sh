#!/usr/bin/env bash
set -euo pipefail
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed."
  exit 0
fi
echo "===== DOCKER CONTAINERS ====="; docker ps -a
echo "===== DOCKER IMAGES ====="; docker images
echo "===== DOCKER DISK USAGE ====="; docker system df
