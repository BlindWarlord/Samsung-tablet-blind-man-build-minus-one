#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
LOG_FILE="${HOME}/godmode_setup_$(date +%Y%m%d_%H%M%S).log"

# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

exec > >(tee -a "${LOG_FILE}") 2>&1

on_error() {
  local line="$1"
  speak "Setup failed at line ${line}. Check log file ${LOG_FILE}."
}
trap 'on_error $LINENO' ERR

announce_step "1" "Initializing Accessibility Guardian setup for Samsung Galaxy Tab S8."
require_termux_api
require_commands pkg git jq

announce_step "2" "Running hardware safety checks before package installation."
assert_hardware_safety

announce_step "3" "Updating package index and upgrading installed packages."
pkg update -y
pkg upgrade -y

announce_step "4" "Installing core tools: git, python, nodejs, clang, make, jq, ncurses-utils, termux-api, and android-tools."
pkg install -y git python nodejs clang make jq ncurses-utils termux-api android-tools

announce_step "5" "Configuring global Git identity for BlindWarlord."
git config --global user.name "BlindWarlord"
git config --global user.email "blindwarlord@users.noreply.github.com"
git config --global pull.rebase false

announce_step "6" "Configuring accessibility aliases and command helpers."
"${SCRIPT_DIR}/configure_aliases.sh"

announce_step "7" "Preparing repository essentials in current project folder."
require_repo_or_init
if [ -f "${PROJECT_ROOT}/config/git-commit-template.txt" ]; then
  git config --global commit.template "${PROJECT_ROOT}/config/git-commit-template.txt"
  speak "Git commit template configured globally."
fi

announce_step "8" "Running installation verification checks."
"${SCRIPT_DIR}/install_verify.sh"

announce_step "9" "Setup complete. You can run talk-test, whereami, checkpoint, gh-push, panic-stop, or shizuku-reconnect."
speak "Important: disable battery optimization for Shizuku and your automation app to keep persistence stable."
