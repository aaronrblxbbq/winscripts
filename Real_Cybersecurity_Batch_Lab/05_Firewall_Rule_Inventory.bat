@echo off
setlocal
title Cyber Lab - Firewall Rule Inventory
color 0B
set "OUT=%USERPROFILE%\Desktop\CyberLab_FirewallRules.csv"
powershell -NoProfile -Command "Get-NetFirewallRule -ErrorAction SilentlyContinue | Select-Object DisplayName,Enabled,Direction,Action,Profile,PolicyStoreSourceType | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath '%OUT%'"
echo Firewall rule inventory saved to "%OUT%"
echo Review enabled inbound Allow rules carefully.
pause
