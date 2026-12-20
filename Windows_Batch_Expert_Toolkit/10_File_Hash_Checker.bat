@echo off
setlocal
title File Hash Checker
color 0B
set /p "file=Enter full path to a file: "
if not exist "%file%" echo File not found.& pause & exit /b 1
echo SHA256:
certutil -hashfile "%file%" SHA256
pause
