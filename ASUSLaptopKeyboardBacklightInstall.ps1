Start-Transcript -Path $env:TEMP/kbd-transcript.log -Force
New-Item -ItemType Directory -Force C:/ProgramData/KeyboardBacklight | Out-Null
Copy-Item $PSScriptRoot/ASUSLaptopKeyboardBacklightFix.ps1 C:/ProgramData/KeyboardBacklight/kbd.ps1 -Force
$a=New-ScheduledTaskAction -Execute powershell.exe -Argument '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:/ProgramData/KeyboardBacklight/kbd.ps1'
$t1=New-ScheduledTaskTrigger -AtStartup
$t2=New-ScheduledTaskTrigger -AtLogOn
$cls=Get-CimClass MSFT_TaskEventTrigger Root/Microsoft/Windows/TaskScheduler
$t3=New-CimInstance -CimClass $cls -ClientOnly
$t3.Subscription='<QueryList><Query Id="0" Path="System"><Select Path="System">*[System[Provider[@Name=''Microsoft-Windows-Power-Troubleshooter''] and EventID=1]]</Select></Query></QueryList>'
$t3.Enabled=$true
$pr=New-ScheduledTaskPrincipal -UserId SYSTEM -LogonType ServiceAccount -RunLevel Highest
$s=New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -MultipleInstances IgnoreNew
Register-ScheduledTask -TaskName KeyboardBacklightAlwaysOn -Action $a -Trigger $t1,$t2,$t3 -Principal $pr -Settings $s -Force -ErrorAction Stop
Stop-Transcript
