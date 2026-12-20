@echo off
setlocal
title Cyber Lab - Failed Logon Audit
color 0E
echo Recent failed logon events (Security event ID 4625).
echo Note: reading the Security log may require Administrator rights.
powershell -NoProfile -Command "Get-WinEvent -FilterHashtable @{LogName='Security';Id=4625} -MaxEvents 40 -ErrorAction SilentlyContinue | Select-Object TimeCreated,Id,ProviderName,Message | Format-List"
if errorlevel 1 echo Could not read the Security log. Try an elevated terminal or check audit policy.
pause
