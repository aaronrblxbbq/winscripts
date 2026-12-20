@echo off
setlocal
title Recent Windows Events
color 0E
set /p "n=How many recent System warnings/errors? [30]: "
if not defined n set "n=30"
powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='System';Level=2,3} -MaxEvents %n% -ErrorAction SilentlyContinue | Select-Object TimeCreated,Id,LevelDisplayName,ProviderName,Message | Format-List"
pause
