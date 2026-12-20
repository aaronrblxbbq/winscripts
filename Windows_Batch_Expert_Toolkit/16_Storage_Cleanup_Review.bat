@echo off
setlocal
title Storage Cleanup Review
color 0E
echo Temporary folder size (approx):
powershell -NoProfile -Command "$p=$env:TEMP; $s=(Get-ChildItem -LiteralPath $p -File -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum; '{0:N1} MB in {1}' -f ($s/1MB),$p"
echo.
echo Windows Disk Cleanup utility:
echo You can run cleanmgr manually and review every option before deleting.
echo This script intentionally deletes nothing.
pause
