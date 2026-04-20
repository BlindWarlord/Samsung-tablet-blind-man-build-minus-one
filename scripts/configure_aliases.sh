#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
# shellcheck disable=SC1091
source "${SCRIPT_DIR}/lib_accessibility.sh"

TEMPLATE_FILE="${PROJECT_ROOT}/config/bash_aliases.template"
ALIASES_FILE="${HOME}/.bash_aliases"
START_MARK="# >>> SAMSUNG_BLINDMAN_BUILD >>>"
END_MARK="# <<< SAMSUNG_BLINDMAN_BUILD <<<"

require_commands sed grep cat
ensure_bash_aliases_loaded

if [ ! -f "${TEMPLATE_FILE}" ]; then
  fail_with_audio "Alias template file missing: ${TEMPLATE_FILE}"
fi

rendered_aliases="$(sed "s|__PROJECT_ROOT__|${PROJECT_ROOT}|g" "${TEMPLATE_FILE}")"

if grep -q "${START_MARK}" "${ALIASES_FILE}"; then
  speak "Existing Samsung alias block found. Updating it."
  awk -v start="${START_MARK}" -v end="${END_MARK}" '
    $0==start {skip=1; next}
    $0==end {skip=0; next}
    !skip {print}
  ' "${ALIASES_FILE}" > "${ALIASES_FILE}.tmp"
  mv "${ALIASES_FILE}.tmp" "${ALIASES_FILE}"
fi

{
  echo ""
  echo "${START_MARK}"
  echo "${rendered_aliases}"
  echo "${END_MARK}"
} >> "${ALIASES_FILE}"

if ! grep -q 'source ~/.bash_aliases' "${HOME}/.bashrc"; then
  echo 'source ~/.bash_aliases' >> "${HOME}/.bashrc"
fi

# shellcheck disable=SC1090
source "${ALIASES_FILE}" || true
speak "Accessibility aliases configured in ${ALIASES_FILE}."
