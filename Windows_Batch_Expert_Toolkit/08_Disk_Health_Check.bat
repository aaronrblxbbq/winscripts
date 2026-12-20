@echo off
setlocal
title Disk Health Check
color 0A
echo Physical disk health indicators:
powershell -NoProfile -Command "Get-PhysicalDisk -ErrorAction SilentlyContinue | Select-Object FriendlyName,MediaType,HealthStatus,OperationalStatus,Size | Format-Table -Auto"
echo.
echo File system status:
powershell -NoProfile -Command "Get-Volume | Where-Object DriveLetter | Select-Object DriveLetter,FileSystem,HealthStatus,@{n='SizeGB';e={[math]::Round($_.Size/1GB,1)}},@{n='FreeGB';e={[math]::Round($_.SizeRemaining/1GB,1)}} | Format-Table -Auto"
echo.
echo This is an informational check; it does not repair disks.
pause
