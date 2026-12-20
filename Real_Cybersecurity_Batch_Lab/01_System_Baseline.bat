@echo off
setlocal
title Cyber Lab - System Baseline
color 0A
set "OUT=%USERPROFILE%\Desktop\CyberLab_SystemBaseline.txt"
(
 echo SYSTEM BASELINE - %DATE% %TIME%
 echo Computer: %COMPUTERNAME%
 echo User: %USERNAME%
 echo.
 systeminfo
 echo.
 echo INSTALLED HOTFIXES
 powershell -NoProfile -Command "Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 30 | Format-Table -Auto"
) > "%OUT%" 2>&1
echo Report saved to "%OUT%"
pause
