#!/usr/bin/env bash
# Simple backup script: tar a folder, keep only last N backups.
# I made this to practise bash + cron. Test with --dry-run first.
set -euo pipefail

SOURCE_DIR="${1:-}"
BACKUP_DIR="${2:-$HOME/backups}"
KEEP="${KEEP:-5}"
DRY_RUN=0

if [[ "${3:-}" == "--dry-run" || "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=1
fi

if [[ -z "$SOURCE_DIR" || "$SOURCE_DIR" == "--dry-run" ]]; then
    echo "Usage: $0 <folder-to-backup> [backup-folder] [--dry-run]"
    exit 1
fi

if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "Folder not found: $SOURCE_DIR"
    exit 1
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
NAME="$(basename "$SOURCE_DIR")"
ARCHIVE="$BACKUP_DIR/${NAME}-${TIMESTAMP}.tar.gz"

if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] would create: $ARCHIVE"
    echo "[dry-run] would keep last $KEEP backups in $BACKUP_DIR"
    exit 0
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$NAME"
echo "Backup created: $ARCHIVE"

# Rotation: delete old backups, keep newest $KEEP
ls -1t "$BACKUP_DIR"/"${NAME}"-*.tar.gz 2>/dev/null | tail -n +$((KEEP + 1)) | while read -r old; do
    echo "Deleting old backup: $old"
    rm -f "$old"
done
