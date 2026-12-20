@echo off
setlocal
title Network Inspector
color 0B
echo === NETWORK CONFIGURATION ===
ipconfig /all
echo.
echo === ROUTING TABLE ===
route print
echo.
echo === DNS CACHE SUMMARY ===
ipconfig /displaydns | more
pause
