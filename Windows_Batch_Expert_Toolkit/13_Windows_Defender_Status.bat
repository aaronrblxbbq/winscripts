@echo off
setlocal
title Defender Status
color 0A
powershell -NoProfile -Command "Get-MpComputerStatus -ErrorAction SilentlyContinue | Select-Object AMServiceEnabled,AntivirusEnabled,RealTimeProtectionEnabled,BehaviorMonitorEnabled,AntivirusSignatureLastUpdated | Format-List"
echo.
echo Quick scan can be started from Windows Security. This script only reports status.
pause
