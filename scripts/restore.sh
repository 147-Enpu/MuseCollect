#!/usr/bin/env sh
set -eu

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
DB_PATH="$ROOT_DIR/data/musecollect.db"
BACKUP_DIR="$ROOT_DIR/data/backups"
BACKUP_PATH="${1:-}"

if [ -z "$BACKUP_PATH" ]; then
  BACKUP_PATH="$(find "$BACKUP_DIR" -name 'musecollect-*.db' -type f | sort | tail -n 1)"
fi

if [ -z "$BACKUP_PATH" ] || [ ! -f "$BACKUP_PATH" ]; then
  echo "No backup found. Pass a backup path or create one with scripts/backup.sh."
  exit 1
fi

cp "$BACKUP_PATH" "$DB_PATH"
echo "Restored database from: $BACKUP_PATH"

