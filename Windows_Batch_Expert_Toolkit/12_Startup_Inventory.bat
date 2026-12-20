@echo off
setlocal
title Startup Inventory
color 0E
echo Startup commands registered for the current machine/user:
powershell -NoProfile -Command "Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,Location,User | Format-List"
echo.
echo Startup folders:
echo %APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
echo %ProgramData%\Microsoft\Windows\Start Menu\Programs\Startup
pause
