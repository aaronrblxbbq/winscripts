@echo off
setlocal
title Battery Report
color 0A
set "OUT=%USERPROFILE%\Desktop\battery-report.html"
powercfg /batteryreport /output "%OUT%"
echo Battery report created: %OUT%
pause
