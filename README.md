# KeyboardBacklightFix

ASUS Vivobook keyboard backlight always on: at boot (before login), logon, and wake.

Registry values alone do not turn the hardware light on. This reapplies ASUS registry settings and calls ASUS ATK WMI `DEVS` device `0x00050021` with level `131` (max) every second for 5 minutes.

## Install (admin PowerShell)

```powershell
.\KeyboardBacklightInstall.ps1
```

Registers scheduled task `KeyboardBacklightAlwaysOn` as SYSTEM at startup, logon, and wake-from-sleep.
