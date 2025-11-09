#!/usr/bin/env bash
set -euo pipefail
dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"

PS3="Choose an option: "
options=("Run Backup" "Update & Clean" "Scan Logs" "Run ALL" "Quit")

select opt in "${options[@]}"; do
  case "$REPLY" in
    1) "$dir/backup.sh" ;;
    2) "$dir/update_and_clean.sh" ;;
    3) "$dir/log_monitor.sh" ;;
    4) "$dir/backup.sh" && "$dir/update_and_clean.sh" && "$dir/log_monitor.sh" ;;
    5) echo "Goodbye."; exit 0 ;;
    *) echo "Invalid choice."; ;;
  esac
done
