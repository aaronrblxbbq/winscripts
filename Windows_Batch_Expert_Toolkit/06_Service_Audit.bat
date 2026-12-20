@echo off
setlocal
title Windows Service Audit
color 0B
echo Running services:
powershell -NoProfile -Command "Get-Service | Where-Object Status -eq 'Running' | Sort-Object DisplayName | Format-Table Status,Name,DisplayName -Auto"
echo.
echo Automatic-start services:
powershell -NoProfile -Command "Get-CimInstance Win32_Service | Where-Object StartMode -eq 'Auto' | Sort-Object Name | Select-Object Name,State,StartName | Format-Table -Auto"
pause
