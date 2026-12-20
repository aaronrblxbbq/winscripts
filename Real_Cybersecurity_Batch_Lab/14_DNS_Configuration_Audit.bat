@echo off
setlocal
title Cyber Lab - DNS Configuration Audit
color 0B
echo === DNS server configuration ===
powershell -NoProfile -Command "Get-DnsClientServerAddress | Where-Object {$_.ServerAddresses.Count -gt 0} | Format-Table InterfaceAlias,AddressFamily,ServerAddresses -Auto"
echo.
set /p "HOST=Domain to resolve [example.com]: "
if not defined HOST set "HOST=example.com"
echo.
nslookup "%HOST%"
echo.
echo DNS cache entry count (summary):
ipconfig /displaydns | find /c "Record Name"
echo.
echo No DNS settings or cache entries were changed.
pause
