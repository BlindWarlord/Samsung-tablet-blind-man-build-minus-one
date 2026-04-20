#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

required_scripts=(
  scripts/GodMode_S8_Accessibility_2026.sh
  scripts/configure_aliases.sh
  scripts/gh_push.sh
  scripts/checkpoint.sh
  scripts/rollback.sh
  scripts/system_health_check.sh
  scripts/shizuku_keeper_watchdog.sh
  scripts/shizuku_adb_tcpip_5555.sh
)

for script in "${required_scripts[@]}"; do
  if [ ! -f "${script}" ]; then
    echo "FAIL: Missing script ${script}"
    exit 1
  fi
  if [ ! -x "${script}" ]; then
    echo "FAIL: Script not executable ${script}"
    exit 1
  fi
done

if [ ! -f "${HOME}/.bash_aliases" ]; then
  echo "FAIL: ~/.bash_aliases not found"
  exit 1
fi

for alias_name in talk-on whereami gh-push checkpoint panic-stop; do
  if ! grep -q "alias ${alias_name}=" "${HOME}/.bash_aliases"; then
    echo "FAIL: Alias ${alias_name} not found in ~/.bash_aliases"
    exit 1
  fi
done

echo "PASS: Command suite scripts and aliases look good"
