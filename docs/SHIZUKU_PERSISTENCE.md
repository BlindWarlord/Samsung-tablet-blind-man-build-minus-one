# Shizuku Persistence (Methods #2 and #4)

This project implements the two selected persistence strategies.

## Method #2: Shizuku Keeper watchdog
Script: `scripts/shizuku_keeper_watchdog.sh`

### What it does
- Runs continuously in a loop
- Checks if Shizuku process appears active
- Attempts restart sequence if not active
- Announces state changes with TTS

### Start command
```bash
./scripts/shizuku_keeper_watchdog.sh
```
Optional custom interval:
```bash
./scripts/shizuku_keeper_watchdog.sh 90
```

## Method #4: ADB-over-Network fixed port 5555
Script: `scripts/shizuku_adb_tcpip_5555.sh`

### Setup once
```bash
./scripts/shizuku_adb_tcpip_5555.sh setup
```

### Daily one-tap reconnect
```bash
./scripts/shizuku_adb_tcpip_5555.sh connect
```
Or alias:
```bash
shizuku-reconnect
```

### Reconnect and start Shizuku
```bash
./scripts/shizuku_adb_tcpip_5555.sh start-shizuku
```

## Required Android settings (critical)
Set battery optimization to **Unrestricted** for:
1. Shizuku
2. Termux
3. Automate (or equivalent automation app)

If Android sleeps these apps, persistence will fail.

## Recovery checklist
1. Ensure Developer Options enabled.
2. Ensure Wireless Debugging ON.
3. Run `shizuku-reconnect`.
4. Run `shizuku-start`.
5. Start watchdog with `shizuku-keeper`.
