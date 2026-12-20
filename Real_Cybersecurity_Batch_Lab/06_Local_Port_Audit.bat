@echo off
setlocal
title Cyber Lab - Local Port Audit
color 0A
set "OUT=%USERPROFILE%\Desktop\CyberLab_ListeningPorts.txt"
(
 echo LISTENING TCP PORTS
 powershell -NoProfile -Command "Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | Sort-Object LocalPort | Select-Object LocalAddress,LocalPort,OwningProcess,@{n='Process';e={(Get-Process -Id $_.OwningProcess -ErrorAction SilentlyContinue).ProcessName}} | Format-Table -Auto"
 echo.
 echo UDP ENDPOINTS
 powershell -NoProfile -Command "Get-NetUDPEndpoint -ErrorAction SilentlyContinue | Sort-Object LocalPort | Select-Object LocalAddress,LocalPort,OwningProcess | Format-Table -Auto"
) > "%OUT%" 2>&1
type "%OUT%"
echo Report saved to "%OUT%"
pause
