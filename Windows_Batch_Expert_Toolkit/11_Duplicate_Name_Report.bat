@echo off
setlocal
title Duplicate Filename Report
color 0A
set /p "folder=Folder to scan [Downloads]: "
if not defined folder set "folder=%USERPROFILE%\Downloads"
if not exist "%folder%" echo Folder not found.& pause & exit /b 1
set "out=%USERPROFILE%\Desktop\DuplicateNames.txt"
powershell -NoProfile -Command "Get-ChildItem -LiteralPath '%folder%' -File -Recurse -ErrorAction SilentlyContinue | Group-Object Name | Where-Object Count -gt 1 | ForEach-Object { '--- ' + $_.Name; $_.Group.FullName } | Set-Content -LiteralPath '%out%'"
echo Report saved to "%out%"
pause
