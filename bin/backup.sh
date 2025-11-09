#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "$script_dir/../config.env"

mkdir -p "$BACKUP_DEST" "$LOG_DIR"

ts="$(date +'%Y-%m-%d_%H-%M-%S')"
archive="$BACKUP_DEST/backup-$ts.tar.gz"
log="$LOG_DIR/backup-$ts.log"

{
  echo "[*] Starting backup at $(date)"
  tar -czf "$archive" -C "$BACKUP_SRC" .
  echo "[✓] Backup created: $archive"
} | tee "$log"
