$p='HKLM:/SOFTWARE/ASUS/ASUS System Control Interface/AsusOptimization/ASUS Keyboard Hotkeys'
for($i=0;$i -lt 1000;$i++){
Set-ItemProperty $p KeybdBatteryAutoLight 0
Set-ItemProperty $p KeybdBatteryThreshold 0
Set-ItemProperty $p TurnOffKeybdLight 31536000
Set-ItemProperty $p TurnOffKeybdLightDC 31536000
Set-ItemProperty $p TurnOffKeybdLightMode 0
Set-ItemProperty $p AutoKeybdLightDimPrompt 0
New-ItemProperty $p KeybdLightLevel -Value 131 -PropertyType DWord -Force | Out-Null
try{ Invoke-CimMethod (Get-CimInstance -Namespace root/wmi -ClassName AsusAtkWmi_WMNB) -MethodName DEVS -Arguments @{Device_ID=[uint32]0x00050021; Control_status=[uint32]131} | Out-Null }catch{}
Start-Sleep -Milliseconds 10
}
