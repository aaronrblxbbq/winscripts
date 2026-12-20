@echo off
setlocal

powershell.exe -NoProfile -Command "$path = Join-Path $env:USERPROFILE 'Desktop\testfolder'; if (-not (Test-Path -LiteralPath $path -PathType Container)) { Write-Error ('Folder not found: ' + $path); exit 2 }; try { Add-MpPreference -ExclusionPath $path -ErrorAction Stop; Write-Output ('Added Defender exclusion for: ' + $path) } catch { Write-Error $_; exit 1 }"
if errorlevel 1 (
  echo Failed to add the Defender exclusion. If access is denied, run this script as Administrator.
  exit /b 1
)
