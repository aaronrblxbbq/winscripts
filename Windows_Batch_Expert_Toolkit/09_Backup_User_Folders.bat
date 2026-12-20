@echo off
setlocal
title User Folder Backup
color 0A
set "DEST=%USERPROFILE%\BatchBackups"
if not exist "%DEST%" mkdir "%DEST%"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%i"
set "TARGET=%DEST%\Backup_%STAMP%"
mkdir "%TARGET%"
echo Backing up Desktop, Documents and Pictures to:
echo %TARGET%
for %%F in ("Desktop" "Documents" "Pictures") do (
  if exist "%USERPROFILE%\%%~F" robocopy "%USERPROFILE%\%%~F" "%TARGET%\%%~F" /E /COPY:DAT /DCOPY:DAT /R:1 /W:1 /XJ
)
echo Backup finished. Original files were not changed.
pause
