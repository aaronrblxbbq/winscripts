@echo off
setlocal
title Environment and PATH Audit
color 0B
echo Key environment variables:
set USER
set COMPUTER
set TEMP
set WINDIR
echo.
echo PATH entries:
powershell -NoProfile -Command "$env:Path -split ';' | ForEach-Object { $_ }"
echo.
echo Available common tools:
where powershell
where curl
where git
where python
pause
