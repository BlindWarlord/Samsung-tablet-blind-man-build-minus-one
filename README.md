# Samsung Tablet Blindman Build 1

Phase 1: **Termux Accessibility Foundation** for Samsung Galaxy Tab S8.

This repository provides a production-ready, audio-first setup for blind developers using Termux.

## Who this is for
- Primary user: **BlindWarlord**
- Device: **Samsung Galaxy Tab S8**
- Environment: **Fresh Termux install**
- Accessibility requirement: **TTS feedback for all critical operations**

## What is included
- Main setup bootstrap: `scripts/GodMode_S8_Accessibility_2026.sh`
- Safety gates before installs (battery and temperature)
- Core package install automation (git, python, nodejs, clang, make, jq, ncurses-utils, termux-api, android-tools)
- Accessibility aliases in `~/.bash_aliases`
- Shizuku persistence scripts (Method #2 watchdog and Method #4 TCP/IP port 5555)
- Rollback and checkpoint system with Git tags
- Testing scripts for install verification, TTS, commands, and Shizuku connectivity

## Quick start (audio-first)
1. Open Termux in your tablet.
2. Clone this repository.
3. Run:
   ```bash
   cd Samsung-Tablet-Blindman-Build-1
   chmod +x scripts/*.sh tests/*.sh
   ./scripts/GodMode_S8_Accessibility_2026.sh
   ```
4. Reload shell:
   ```bash
   source ~/.bashrc
   ```
5. Try:
   - `talk-test`
   - `whereami`
   - `health-check`

## Required aliases (installed automatically)
- `talk-on` → Opens Android Accessibility settings
- `whereami` → Speaks battery and temperature
- `gh-push` → Stages, commits, and pushes
- `checkpoint` → Creates commit/tag restore point
- `panic-stop` → Kills Ollama local models immediately

Extra helpful aliases:
- `shizuku-keeper`
- `shizuku-reconnect`
- `shizuku-start`

## Shizuku persistence included
- **Method #2:** `scripts/shizuku_keeper_watchdog.sh`
- **Method #4:** `scripts/shizuku_adb_tcpip_5555.sh`

Read: `docs/SHIZUKU_PERSISTENCE.md`

## Safety defaults
Defined in `config/defaults.conf`:
- Minimum battery: 20%
- Maximum temperature: 40°C
- Shizuku watchdog interval: 120 seconds

## Testing
Run full suite:
```bash
./tests/run_all_tests.sh
```

## Documentation
- `INSTALLATION.md`
- `docs/COMMAND_REFERENCE.md`
- `docs/SAFETY_MONITORING.md`
- `docs/SHIZUKU_PERSISTENCE.md`
- `docs/ROLLBACK_AND_CHECKPOINTS.md`

## License
MIT License (`LICENSE`)
