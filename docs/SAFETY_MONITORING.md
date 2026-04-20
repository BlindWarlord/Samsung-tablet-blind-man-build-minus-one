# Safety and Monitoring

## Purpose
Protect device stability during setup and model operations.

## Default thresholds
From `config/defaults.conf`:
- `MIN_BATTERY_PERCENT=20`
- `MAX_TEMPERATURE_C=40`

## Safety gate behavior
Main setup script blocks installation if:
- Battery is below minimum threshold
- Temperature is above max threshold

All failures are announced through TTS.

## Health check
Run:
```bash
./scripts/system_health_check.sh
```
Output includes:
- battery_percent
- temperature_c
- status (`healthy`, `battery_low`, `hot`, `battery_low_and_hot`)

## Continuous monitors
Battery monitor:
```bash
./scripts/monitor_battery.sh 20 300
```

Temperature monitor:
```bash
./scripts/monitor_temperature.sh 40 300
```

Parameters:
1. Threshold
2. Polling interval (seconds)

## Recommended operation policy
1. Do not run heavy installs under 30% battery.
2. Pause model workloads above 40°C.
3. Use `panic-stop` if tablet starts throttling.
4. Keep battery optimization unrestricted for Termux and automation apps.
