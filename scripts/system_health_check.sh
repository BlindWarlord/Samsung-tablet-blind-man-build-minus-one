#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_termux_api
require_commands jq awk

battery="$(battery_percent)"
temp="$(device_temperature_c)"

status="healthy"
if [ "${battery}" -lt "${MIN_BATTERY_PERCENT}" ]; then
  status="battery_low"
fi

awk -v t="${temp}" -v max="${MAX_TEMPERATURE_C}" 'BEGIN {exit !(t > max)}'
if [ "$?" -eq 0 ]; then
  if [ "${status}" = "battery_low" ]; then
    status="battery_low_and_hot"
  else
    status="hot"
  fi
fi

case "${status}" in
  healthy)
    speak "System health green. Battery ${battery} percent. Temperature ${temp} degrees Celsius."
    ;;
  battery_low)
    speak "System warning. Battery ${battery} percent is below ${MIN_BATTERY_PERCENT}. Temperature ${temp} degrees Celsius."
    ;;
  hot)
    speak "System warning. Temperature ${temp} exceeds ${MAX_TEMPERATURE_C} degrees Celsius. Battery ${battery} percent."
    ;;
  battery_low_and_hot)
    speak "Critical warning. Battery ${battery} percent and temperature ${temp} exceeds safe limits."
    ;;
esac

echo "battery_percent=${battery}"
echo "temperature_c=${temp}"
echo "status=${status}"
