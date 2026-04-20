#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands adb

mode="${1:-connect}"
target="${ADB_HOST}:${ADB_PORT}"

print_manual_steps() {
  cat <<'STEPS'
Manual prep steps (run once on Android):
1. Open Developer options.
2. Enable Wireless debugging.
3. Pair device with pairing code once.
4. In Android Settings > Apps > Shizuku and your automation app, set Battery optimization to Unrestricted.
STEPS
}

case "${mode}" in
  setup)
    speak "Configuring ADB over network fixed port ${ADB_PORT}."
    print_manual_steps
    adb tcpip "${ADB_PORT}"
    adb connect "${target}"
    speak "ADB network setup complete on ${target}."
    ;;
  connect)
    speak "Running one tap reconnection to ${target}."
    adb connect "${target}"
    speak "ADB reconnected. You can now restart Shizuku if required."
    ;;
  start-shizuku)
    speak "Connecting ADB and starting Shizuku service command."
    adb connect "${target}"
    adb shell "${SHIZUKU_START_CMD}"
    speak "Shizuku start command sent."
    ;;
  *)
    fail_with_audio "Usage: shizuku_adb_tcpip_5555.sh [setup|connect|start-shizuku]"
    ;;
esac
