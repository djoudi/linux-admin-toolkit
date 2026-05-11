#!/usr/bin/env bash
set -euo pipefail
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed."
  exit 0
fi
docker system prune -f
docker volume prune -f
docker builder prune -f
