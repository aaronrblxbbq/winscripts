@echo off
setlocal
title Wi-Fi Profile Inventory
color 0B
echo Saved Wi-Fi profile names (passwords are not displayed):
netsh wlan show profiles
pause
