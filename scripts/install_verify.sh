#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

required_cmds=(git python node npm clang jq tput termux-tts-speak termux-battery-status)
missing=()

for cmd in "${required_cmds[@]}"; do
  if ! command -v "${cmd}" >/dev/null 2>&1; then
    missing+=("${cmd}")
  fi
done

if [ "${#missing[@]}" -gt 0 ]; then
  fail_with_audio "Verification failed. Missing commands: ${missing[*]}"
fi

if [ ! -f "${HOME}/.bash_aliases" ]; then
  fail_with_audio "Verification failed. ${HOME}/.bash_aliases not found."
fi

for alias_name in talk-on whereami gh-push checkpoint panic-stop; do
  if ! grep -q "alias ${alias_name}=" "${HOME}/.bash_aliases"; then
    fail_with_audio "Verification failed. Alias ${alias_name} missing from .bash_aliases."
  fi
done

speak "Installation verification successful. Core tools and aliases are ready."
