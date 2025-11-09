#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "$script_dir/../config.env"

ts="$(date +'%Y-%m-%d_%H-%M-%S')"
log="$LOG_DIR/update-$ts.log"

{
  echo "[*] Running system update at $(date)"
  sudo apt update
  sudo apt -y upgrade
  sudo apt -y autoremove
  sudo apt -y autoclean
  echo "[✓] Update complete."
} | tee "$log"
