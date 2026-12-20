@echo off
setlocal
title Cyber Lab - SHA256 File Verifier
color 0A
set /p "FILE=Full path to file: "
if not exist "%FILE%" (
 echo File not found.
 pause
 exit /b 1
)
echo.
echo Actual SHA-256:
certutil -hashfile "%FILE%" SHA256
echo.
set /p "EXPECTED=Paste expected 64-character SHA256 hash: "
powershell -NoProfile -Command "$actual=(Get-FileHash -LiteralPath $env:FILE -Algorithm SHA256).Hash; $expected=$env:EXPECTED.Trim().ToUpper(); if ($actual -eq $expected) { Write-Host 'MATCH: file content matches the expected hash.' -ForegroundColor Green } else { Write-Host 'NO MATCH: hash differs.' -ForegroundColor Red }"
pause
