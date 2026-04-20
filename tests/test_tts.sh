#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

if ! command -v termux-tts-speak >/dev/null 2>&1; then
  echo "FAIL: termux-tts-speak not found"
  exit 1
fi

termux-tts-speak "TTS test successful for Samsung Blindman Build." >/dev/null 2>&1 || {
  echo "FAIL: termux-tts-speak command failed"
  exit 1
}

echo "PASS: TTS command is functional"
