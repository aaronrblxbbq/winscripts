@echo off
setlocal
title Cyber Lab - Startup Entry Audit
color 0A
echo === Startup commands reported by Windows ===
powershell -NoProfile -Command "Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,Location,User | Format-List"
echo.
echo === Startup folders ===
echo Current user: %APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
echo All users:     %ProgramData%\Microsoft\Windows\Start Menu\Programs\Startup
echo.
echo === Run registry key names and values ===
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" 2>nul
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run" 2>nul
pause
