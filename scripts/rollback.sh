#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands git
require_repo_or_init

if [ "$#" -lt 1 ]; then
  fail_with_audio "Usage: rollback.sh <checkpoint-tag>. Example: rollback.sh checkpoint-manual-20260101-123000"
fi

tag="$1"

if ! git rev-parse "${tag}" >/dev/null 2>&1; then
  fail_with_audio "Checkpoint tag ${tag} does not exist."
fi

speak "Rolling back repository to checkpoint ${tag}."
git reset --hard "${tag}"

speak "Rollback complete. Repository state restored to ${tag}."
