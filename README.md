# KeyboardBacklightFix

ASUS Vivobook keyboard backlight always on: at boot (before login), logon, and wake.

Registry values alone do not turn the hardware light on. This reapplies ASUS registry settings and calls ASUS ATK WMI `DEVS` device `0x00050021` with level `131` (max) every second for 5 minutes.

## Install (admin PowerShell)

```powershell
.\KeyboardBacklightInstall.ps1
```

Registers scheduled task `KeyboardBacklightAlwaysOn` as SYSTEM at startup, logon, and wake-from-sleep.

## Why two files?

- `KeyboardBacklightFix.ps1` — the fix itself. Loop that runs automatically at boot/logon/wake: reapplies registry settings + WMI call to turn hardware light on. You do not run this manually.
- `KeyboardBacklightInstall.ps1` — one-time installer. Run once as admin: copies Fix to `C:\ProgramData\KeyboardBacklight\kbd.ps1` and registers scheduled task `KeyboardBacklightAlwaysOn` (SYSTEM, startup/logon/wake).
