#!/data/data/com.termux/files/usr/bin/bash
set -o pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
CONFIG_FILE="${PROJECT_ROOT}/config/defaults.conf"

if [ -f "${CONFIG_FILE}" ]; then
  # shellcheck disable=SC1090
  source "${CONFIG_FILE}"
fi

: "${MIN_BATTERY_PERCENT:=20}"
: "${MAX_TEMPERATURE_C:=40}"
: "${HEALTH_REPORT_VOICE_RATE:=1.0}"
: "${SHIZUKU_CHECK_INTERVAL_SECONDS:=120}"
: "${SHIZUKU_RESTART_COOLDOWN_SECONDS:=15}"
: "${SHIZUKU_START_CMD:=sh /storage/emulated/0/Android/data/moe.shizuku.privileged.api/start.sh}"
: "${ADB_HOST:=127.0.0.1}"
: "${ADB_PORT:=5555}"

speak() {
  local message="$*"
  echo "${message}"
  if command -v termux-tts-speak >/dev/null 2>&1; then
    termux-tts-speak "${message}" >/dev/null 2>&1 || true
  fi
}

announce_step() {
  local step="$1"
  local message="$2"
  speak "Step ${step}. ${message}"
}

fail_with_audio() {
  local message="$1"
  speak "Error. ${message}"
  exit 1
}

require_commands() {
  local missing=()
  local cmd
  for cmd in "$@"; do
    if ! command -v "${cmd}" >/dev/null 2>&1; then
      missing+=("${cmd}")
    fi
  done

  if [ "${#missing[@]}" -gt 0 ]; then
    fail_with_audio "Missing required command(s): ${missing[*]}"
  fi
}

require_termux_api() {
  if ! command -v termux-battery-status >/dev/null 2>&1; then
    fail_with_audio "Termux API missing. Install Termux:API app and pkg install termux-api."
  fi
}

battery_percent() {
  termux-battery-status | jq -r '.percentage // 0'
}

device_temperature_c() {
  termux-battery-status | jq -r '.temperature // 0'
}

assert_hardware_safety() {
  require_termux_api
  require_commands jq

  local battery temp
  battery="$(battery_percent)"
  temp="$(device_temperature_c)"

  if [ "${battery}" -lt "${MIN_BATTERY_PERCENT}" ]; then
    fail_with_audio "Battery is ${battery} percent. Minimum required is ${MIN_BATTERY_PERCENT} percent."
  fi

  awk -v t="${temp}" -v max="${MAX_TEMPERATURE_C}" 'BEGIN {exit !(t > max)}'
  if [ "$?" -eq 0 ]; then
    fail_with_audio "Temperature is ${temp} degrees Celsius. Maximum allowed is ${MAX_TEMPERATURE_C}."
  fi

  speak "Safety gate passed. Battery ${battery} percent. Temperature ${temp} degrees Celsius."
}

require_repo_or_init() {
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    return 0
  fi
  speak "No git repository found here. Initializing a new repository."
  git init >/dev/null
}

ensure_bash_aliases_loaded() {
  touch "${HOME}/.bash_aliases"
  touch "${HOME}/.bashrc"
  if ! grep -q 'source ~/.bash_aliases' "${HOME}/.bashrc"; then
    echo 'source ~/.bash_aliases' >> "${HOME}/.bashrc"
  fi
}
