#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands git date

label="${1:-manual}"
timestamp="$(date +%Y%m%d-%H%M%S)"
tag="checkpoint-${label}-${timestamp}"
message="Checkpoint (${label}) at ${timestamp}"

require_repo_or_init

if ! git diff --quiet || ! git diff --cached --quiet || [ -n "$(git ls-files --others --exclude-standard)" ]; then
  speak "Changes detected. Creating checkpoint commit."
  git add -A
  git commit -m "${message}"
else
  speak "No file changes detected. Creating lightweight checkpoint tag only."
fi

git tag -a "${tag}" -m "${message}"
speak "Checkpoint created successfully with tag ${tag}."
echo "${tag}"
