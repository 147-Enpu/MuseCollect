#!/usr/bin/env sh
set -eu

ROOT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)"
DB_PATH="$ROOT_DIR/data/musecollect.db"
BACKUP_DIR="$ROOT_DIR/data/backups"
STAMP="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$BACKUP_DIR"

if [ ! -f "$DB_PATH" ]; then
  echo "No database found at $DB_PATH"
  exit 1
fi

cp "$DB_PATH" "$BACKUP_DIR/musecollect-$STAMP.db"
echo "Backup created: $BACKUP_DIR/musecollect-$STAMP.db"

