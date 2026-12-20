@echo off
setlocal
title Process Explorer
color 0A
:again
cls
echo [1] Top processes by CPU time
echo [2] Top processes by memory
echo [3] Find process by name
echo [4] Show tasklist
echo [Q] Quit
set /p "c=Choose: "
if "%c%"=="1" powershell -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 20 ProcessName,Id,CPU | Format-Table -Auto" & pause & goto again
if "%c%"=="2" powershell -NoProfile -Command "Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 20 ProcessName,Id,@{n='RAM_MB';e={[math]::Round($_.WorkingSet64/1MB)}} | Format-Table -Auto" & pause & goto again
if "%c%"=="3" set /p "name=Process name: " & powershell -NoProfile -Command "Get-Process -Name '%name%' -ErrorAction SilentlyContinue | Format-Table ProcessName,Id,CPU,WorkingSet64 -Auto" & pause & goto again
if "%c%"=="4" tasklist & pause & goto again
if /i "%c%"=="q" exit /b
goto again
