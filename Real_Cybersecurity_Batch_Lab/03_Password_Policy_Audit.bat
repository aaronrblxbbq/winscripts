@echo off
setlocal
title Cyber Lab - Password Policy Audit
color 0E
set "OUT=%USERPROFILE%\Desktop\CyberLab_PasswordPolicy.inf"
echo Exporting local security policy (read-only)...
secedit /export /cfg "%OUT%" /areas SECURITYPOLICY
if errorlevel 1 (
 echo Export failed. Try running from an elevated terminal if policy access is restricted.
) else (
 echo Policy export saved to "%OUT%"
 echo.
 findstr /i "MinimumPasswordAge MaximumPasswordAge MinimumPasswordLength PasswordComplexity PasswordHistorySize Lockout" "%OUT%"
)
pause
