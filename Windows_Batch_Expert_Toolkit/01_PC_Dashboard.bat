@echo off
setlocal
title PC Dashboard
color 0A
:menu
cls
echo ================= PC DASHBOARD =================
echo [1] Basic system info   [2] Full system report
echo [3] Disk space          [4] Back to menu
echo [Q] Quit
set /p "c=Choose: "
if /i "%c%"=="1" (
  echo Computer: %COMPUTERNAME%
  echo User: %USERNAME%
  ver
  powershell -NoProfile -Command "Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version,LastBootUpTime"
  pause
  goto menu
)
if /i "%c%"=="2" (
  systeminfo
  pause
  goto menu
)
if /i "%c%"=="3" (
  powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{n='SizeGB';e={[math]::Round($_.Size/1GB,2)}},@{n='FreeGB';e={[math]::Round($_.FreeSpace/1GB,2)}} | Format-Table -Auto"
  pause
  goto menu
)
if /i "%c%"=="4" exit /b
if /i "%c%"=="q" exit /b
goto menu
