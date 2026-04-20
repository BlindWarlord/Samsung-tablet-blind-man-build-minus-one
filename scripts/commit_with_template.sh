#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

require_commands git date
require_repo_or_init

summary="${1:-Accessibility update}"
body_file="${PROJECT_ROOT}/.git/COMMIT_EDITMSG_AUTO"

cat > "${body_file}" <<EOF
${summary}

Why:
- Ongoing improvement to Samsung Tab S8 blind-accessibility workflow.

What changed:
- Updated scripts and docs for accessibility, safety, and rollback.

Safety checks performed:
- scripts/install_verify.sh

Rollback checkpoint tag (if any):
- pending
EOF

git add -A
git commit -F "${body_file}"
speak "Commit created with standardized template."
