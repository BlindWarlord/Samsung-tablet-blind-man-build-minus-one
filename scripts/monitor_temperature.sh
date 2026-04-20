#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_termux_api
require_commands jq awk

threshold="${1:-${MAX_TEMPERATURE_C}}"
interval="${2:-300}"

speak "Temperature monitor started. Threshold ${threshold} degrees Celsius. Interval ${interval} seconds. Press control C to stop."

while true; do
  temp="$(device_temperature_c)"
  awk -v t="${temp}" -v max="${threshold}" 'BEGIN {exit !(t > max)}'
  if [ "$?" -eq 0 ]; then
    speak "Warning. Device temperature ${temp} degrees Celsius exceeds limit ${threshold}. Cool down before heavy tasks."
  else
    speak "Temperature status normal at ${temp} degrees Celsius."
  fi
  sleep "${interval}"
done
