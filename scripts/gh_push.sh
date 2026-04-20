#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands git date
require_repo_or_init

branch="$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo main)"
if [ "${branch}" = "HEAD" ]; then
  branch="main"
fi

message="${1:-Automated accessibility push $(date -u +"%Y-%m-%d %H:%M UTC")}" 

speak "Staging all changes."
git add -A

if git diff --cached --quiet; then
  speak "No staged changes found. Nothing to commit."
  exit 0
fi

speak "Creating commit."
git commit -m "${message}"

if git remote get-url origin >/dev/null 2>&1; then
  speak "Pushing to origin ${branch}."
  git push origin "${branch}"
  speak "Push complete."
else
  fail_with_audio "Git remote origin is not configured. Run git remote add origin with your GitHub repository URL."
fi
