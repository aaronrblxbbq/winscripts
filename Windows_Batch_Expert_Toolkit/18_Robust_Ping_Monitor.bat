@echo off
setlocal
title Ping Monitor
color 0A
set /p "host=Host/IP to monitor [1.1.1.1]: "
if not defined host set "host=1.1.1.1"
set /p "count=Number of tests [10]: "
if not defined count set "count=10"
for /l %%i in (1,1,%count%) do (
  echo.
  echo Test %%i of %count% - %date% %time%
  ping -n 1 -w 1500 "%host%" | findstr /i "TTL timed out unreachable"
  timeout /t 2 >nul
)
pause
