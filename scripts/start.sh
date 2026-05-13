#!/usr/bin/env sh
set -eu

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"

cd "$ROOT_DIR"

if command -v docker >/dev/null 2>&1 && [ -f docker-compose.yml ]; then
  docker compose --profile app up
else
  echo "Docker is not available. Add backend/frontend start commands to scripts/start.sh."
fi

