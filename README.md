# ASUSLaptopKeyboardBacklightFix

## In plain English

This was made and tested on an ASUS Vivobook S 16 S5606MA, using Muse AI.

Your ASUS laptop keyboard has a light under the keys.

Normally, that light turns off by itself. It turns off after about a minute, when you restart, and when the battery gets low. Then you have to turn it back on by hand.

This makes the light stay on.

When you turn your laptop on, restart it, log in, or wake it from sleep, this turns the keyboard light on for you, at full brightness, before you even log in. You do not have to press anything.

That is all it does. It does not change anything else.

## Why are there two files?

- `ASUSLaptopKeyboardBacklightFix.ps1` is the thing that turns the light on. Your laptop runs it by itself. You never need to open it.
- `ASUSLaptopKeyboardBacklightInstall.ps1` is the setup. You run it one time, and it tells Windows to run the first file every time your laptop starts, you log in, or it wakes up.

## How to set it up

1. Download both files and keep them in the same folder.
2. Right-click the Start button and open Terminal as Admin. Say yes if Windows asks.
3. Go to the folder with the files.
4. Run this:

```powershell
.\ASUSLaptopKeyboardBacklightInstall.ps1
```

5. Restart your laptop. The keyboard light should already be on at the login screen.

## How long does it run?

Each time, it runs for 10 seconds, checking every 0.01 seconds that the light is still on. Then it stops. The light stays on after that.

## For nerds

Registry values alone do not turn the hardware light on. The fix reapplies ASUS registry settings (timeout about 1 year, battery dimming off, level 131 = max) and calls ASUS ATK WMI `DEVS` device `0x00050021` with level `131` every 0.01 seconds for 10 seconds. The installer copies it to `C:\ProgramData\KeyboardBacklight\kbd.ps1` and registers scheduled task `KeyboardBacklightAlwaysOn` as SYSTEM at startup, logon, and wake.
