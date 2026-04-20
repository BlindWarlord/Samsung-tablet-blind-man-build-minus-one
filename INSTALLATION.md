# Installation Guide (Screen Reader Optimized)

This guide uses short steps and clear command blocks for accessibility.

## Step 1: Install required Android apps
Install these from F-Droid or official sources:
1. Termux
2. Termux:API
3. Shizuku
4. Automate (for optional watchdog flow)

## Step 2: Prepare Termux once
Open Termux and run:
```bash
pkg update -y
pkg install -y git
termux-setup-storage
```

## Step 3: Clone repository
```bash
git clone https://github.com/BlindWarlord/Samsung-Tablet-Blindman-Build-1.git
cd Samsung-Tablet-Blindman-Build-1
```

## Step 4: Run accessibility foundation bootstrap
```bash
chmod +x scripts/*.sh tests/*.sh
./scripts/GodMode_S8_Accessibility_2026.sh
```

The setup script speaks progress updates and stops if battery or temperature is unsafe.

## Step 5: Reload shell aliases
```bash
source ~/.bashrc
```

## Step 6: Validate installation
```bash
./scripts/install_verify.sh
./tests/test_tts.sh
./tests/test_commands.sh
```

## Step 7: Optional Shizuku persistence setup
Method #4 fixed TCP/IP setup:
```bash
./scripts/shizuku_adb_tcpip_5555.sh setup
```

Start watchdog (Method #2):
```bash
./scripts/shizuku_keeper_watchdog.sh
```

## Step 8: Disable battery optimization (critical)
For each app below, set battery mode to **Unrestricted**:
- Shizuku
- Automate (or your automation app)
- Termux

Without this, Android may stop persistence tasks.

## Daily quick commands
- `talk-on`
- `whereami`
- `health-check`
- `checkpoint`
- `gh-push`
- `panic-stop`
- `shizuku-reconnect`

## Troubleshooting
### Termux TTS not speaking
1. Confirm `Termux:API` app is installed.
2. Run `pkg install termux-api -y`.
3. Run `./tests/test_tts.sh`.

### Shizuku reconnect fails
1. Confirm Developer Options and Wireless Debugging are enabled.
2. Re-run `./scripts/shizuku_adb_tcpip_5555.sh setup`.
3. Check app battery optimization settings.

### Battery/temperature gate blocks setup
1. Charge tablet above threshold (default 20%).
2. Let device cool below 40°C.
3. Re-run setup script.
