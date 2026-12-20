@echo off
setlocal
title Cyber Lab - Local Account Audit
color 0B
echo === Local users ===
net user
echo.
echo === Local administrators ===
net localgroup administrators
echo.
echo === Enabled local accounts (PowerShell) ===
powershell -NoProfile -Command "Get-LocalUser -ErrorAction SilentlyContinue | Select-Object Name,Enabled,LastLogon,PasswordRequired,PasswordExpires | Format-Table -Auto"
pause
