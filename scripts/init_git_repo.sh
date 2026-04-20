#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands git

cd "${PROJECT_ROOT}"
require_repo_or_init

git config user.name "BlindWarlord"
git config user.email "blindwarlord@users.noreply.github.com"
git config pull.rebase false

if [ -f "${PROJECT_ROOT}/config/git-commit-template.txt" ]; then
  git config commit.template "${PROJECT_ROOT}/config/git-commit-template.txt"
fi

if [ -z "$(git remote 2>/dev/null | grep '^origin$' || true)" ]; then
  git remote add origin "git@github.com:BlindWarlord/Samsung-Tablet-Blindman-Build-1.git" || true
fi

speak "Git repository initialized and configured for BlindWarlord."
