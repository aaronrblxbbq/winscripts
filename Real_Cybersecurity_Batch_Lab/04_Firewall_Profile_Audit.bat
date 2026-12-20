@echo off
setlocal
title Cyber Lab - Firewall Profile Audit
color 0A
powershell -NoProfile -Command "Get-NetFirewallProfile | Select-Object Name,Enabled,DefaultInboundAction,DefaultOutboundAction,NotifyOnListen,LogAllowed,LogBlocked,LogFileName | Format-List"
echo.
echo This report does not change firewall settings.
pause
