#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands ps grep sleep date

interval="${1:-${SHIZUKU_CHECK_INTERVAL_SECONDS}}"

is_shizuku_active() {
  ps -A | grep -qiE 'shizuku|moe\.shizuku'
}

attempt_shizuku_start() {
  local adb_target="${ADB_HOST}:${ADB_PORT}"

  speak "Attempting Shizuku restart using ADB network target ${adb_target}."

  if command -v adb >/dev/null 2>&1; then
    adb connect "${adb_target}" >/dev/null 2>&1 || true
    adb shell "${SHIZUKU_START_CMD}" >/dev/null 2>&1 || true
  fi

  am start -n moe.shizuku.privileged.api/moe.shizuku.manager.MainActivity >/dev/null 2>&1 || true
  sleep "${SHIZUKU_RESTART_COOLDOWN_SECONDS}"
}

speak "Shizuku Keeper watchdog started. Checking every ${interval} seconds."
speak "Reminder: Disable battery optimization for Shizuku and your automation app in Android settings."

while true; do
  if is_shizuku_active; then
    speak "Shizuku active. Watchdog check passed at $(date +%H:%M)."
  else
    speak "Shizuku not detected. Starting recovery sequence."
    attempt_shizuku_start
    if is_shizuku_active; then
      speak "Shizuku recovery succeeded."
    else
      speak "Recovery attempt finished but Shizuku still not detected. Manual check recommended."
    fi
  fi
  sleep "${interval}"
done
