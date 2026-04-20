# Command Reference

## Accessibility commands
- `talk-on`
  - Opens Android Accessibility settings and speaks confirmation.

- `talk-test`
  - Speaks an audio test message.

- `whereami`
  - Speaks battery and temperature, then prints values.

## Git workflow commands
- `checkpoint`
  - Runs `scripts/checkpoint.sh manual`
  - Creates a restore point commit/tag.

- `gh-push`
  - Runs `scripts/gh_push.sh`
  - Stages, commits, pushes to current branch.

- `scripts/rollback.sh <checkpoint-tag>`
  - Restores repository to a saved checkpoint tag.

- `scripts/commit_with_template.sh "Summary"`
  - Creates commit with standardized commit template body.

## Safety and monitoring
- `health-check`
  - Runs full system health report via TTS.

- `scripts/monitor_battery.sh [threshold] [interval-seconds]`
  - Continuous battery monitor.

- `scripts/monitor_temperature.sh [threshold] [interval-seconds]`
  - Continuous temperature monitor.

## Shizuku and ADB persistence
- `shizuku-keeper`
  - Starts persistent watchdog loop.

- `shizuku-reconnect`
  - One-tap ADB reconnect to fixed network port.

- `shizuku-start`
  - Reconnect + send Shizuku start command.

- `scripts/shizuku_adb_tcpip_5555.sh setup`
  - Initial fixed-port setup for ADB-over-network.

## Emergency
- `panic-stop`
  - Kills Ollama processes immediately and speaks completion.
