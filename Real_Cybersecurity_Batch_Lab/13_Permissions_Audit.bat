@echo off
setlocal
title Cyber Lab - NTFS Permissions Audit
color 0E
set /p "TARGET=File or folder path to inspect: "
if not exist "%TARGET%" (
 echo Path not found.
 pause
 exit /b 1
)
echo.
echo Effective ACL entries (raw ACL listing):
icacls "%TARGET%"
echo.
echo Parent folder ACL:
for %%I in ("%TARGET%") do icacls "%%~dpI"
echo.
echo This script only reads permissions; it does not change them.
pause
