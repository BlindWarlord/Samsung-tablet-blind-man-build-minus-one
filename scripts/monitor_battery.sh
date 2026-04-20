#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_termux_api
require_commands jq

threshold="${1:-${MIN_BATTERY_PERCENT}}"
interval="${2:-300}"

speak "Battery monitor started. Threshold ${threshold} percent. Interval ${interval} seconds. Press control C to stop."

while true; do
  battery="$(battery_percent)"
  if [ "${battery}" -lt "${threshold}" ]; then
    speak "Warning. Battery low at ${battery} percent. Please charge your tablet now."
  else
    speak "Battery status normal at ${battery} percent."
  fi
  sleep "${interval}"
done
