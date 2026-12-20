@echo off
setlocal
title Connectivity Diagnostics
color 0A
set /p "host=Host to test [example.com]: "
if not defined host set "host=example.com"
echo.
echo === DNS LOOKUP ===
nslookup "%host%"
echo.
echo === PING TEST ===
ping -n 4 "%host%"
echo.
echo === TRACE ROUTE ===
tracert -d -h 12 -w 700 "%host%"
pause
