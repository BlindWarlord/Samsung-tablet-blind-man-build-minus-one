#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
# shellcheck disable=SC1091
source "${PROJECT_ROOT}/scripts/lib_accessibility.sh"

if ! command -v adb >/dev/null 2>&1; then
  echo "FAIL: adb not found. Install android-tools package."
  exit 1
fi

target="${ADB_HOST}:${ADB_PORT}"
if adb connect "${target}" >/tmp/shizuku_connect.log 2>&1; then
  echo "PASS: adb connect ${target}"
else
  echo "WARN: adb connect ${target} failed"
  cat /tmp/shizuku_connect.log
  exit 1
fi

if ps -A | grep -qiE 'shizuku|moe\.shizuku'; then
  echo "PASS: Shizuku process detected"
else
  echo "WARN: Shizuku process not detected. Try scripts/shizuku_adb_tcpip_5555.sh start-shizuku"
  exit 1
fi
