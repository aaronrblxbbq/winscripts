@echo off
setlocal
title Cyber Lab - Microsoft Defender Status
color 0A
powershell -NoProfile -Command "Get-MpComputerStatus -ErrorAction SilentlyContinue | Select-Object AMServiceEnabled,AntivirusEnabled,RealTimeProtectionEnabled,BehaviorMonitorEnabled,IoavProtectionEnabled,AntivirusSignatureLastUpdated | Format-List"
echo.
echo Recent Defender detections, if available:
powershell -NoProfile -Command "Get-MpThreatDetection -ErrorAction SilentlyContinue | Select-Object -First 10 ThreatName,InitialDetectionTime,ActionSuccess,Resources | Format-List"
echo This script reports status only; it does not disable or modify protection.
pause
