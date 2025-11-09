#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
source "$script_dir/../config.env"

ts="$(date +'%Y-%m-%d_%H-%M-%S')"
out="$LOG_DIR/log-monitor-$ts.log"
PATTERN="error|failed|critical|panic"

{
  echo "[*] Scanning logs at $(date)"
  if [[ -f /var/log/syslog ]]; then
    grep -Ei "$PATTERN" /var/log/syslog || true
  else
    echo "[!] syslog not found in WSL."
  fi
  echo "[✓] Scan saved: $out"
} | tee "$out"
