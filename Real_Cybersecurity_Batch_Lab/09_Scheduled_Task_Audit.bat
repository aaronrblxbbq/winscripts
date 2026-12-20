@echo off
setlocal
title Cyber Lab - Scheduled Task Audit
color 0B
set "OUT=%USERPROFILE%\Desktop\CyberLab_ScheduledTasks.csv"
powershell -NoProfile -Command "Get-ScheduledTask -ErrorAction SilentlyContinue | Select-Object TaskPath,TaskName,State,Author,Description | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath '%OUT%'"
echo Scheduled task inventory saved to "%OUT%"
echo Investigate unfamiliar tasks; do not delete tasks solely because their names look unusual.
pause
