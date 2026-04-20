#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

cd "${PROJECT_ROOT}"

run_test() {
  local test_name="$1"
  echo "Running ${test_name}"
  "${SCRIPT_DIR}/${test_name}"
}

run_test test_tts.sh
run_test test_installation_verification.sh
run_test test_commands.sh
run_test test_shizuku.sh

echo "All tests passed"
