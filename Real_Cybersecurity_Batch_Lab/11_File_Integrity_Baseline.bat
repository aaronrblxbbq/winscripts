@echo off
setlocal
title Cyber Lab - File Integrity Baseline
color 0B
set /p "FOLDER=Folder to hash (must be a folder you own): "
if not exist "%FOLDER%\" (
 echo Folder not found.
 pause
 exit /b 1
)
set "OUT=%USERPROFILE%\Desktop\CyberLab_FileHashes.csv"
powershell -NoProfile -Command "$root=$env:FOLDER; Get-ChildItem -LiteralPath $root -File -Recurse -ErrorAction SilentlyContinue | Get-FileHash -Algorithm SHA256 | Select-Object Path,Algorithm,Hash | Export-Csv -NoTypeInformation -Encoding UTF8 -LiteralPath '%OUT%'"
echo SHA-256 baseline saved to "%OUT%"
echo Re-run after your experiment and compare the CSVs to identify changes.
pause
