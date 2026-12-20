@echo off
setlocal
title Cyber Lab - Safe Backup and Restore Test
color 0A
set "ROOT=%USERPROFILE%\Documents\CyberLab_RestoreTest"
set "SRC=%ROOT%\Original"
set "BAK=%ROOT%\Backup"
set "REST=%ROOT%\Restored"
echo This creates sample files only inside:
echo "%ROOT%"
echo It will not use or overwrite your personal documents.
set /p "GO=Continue? Type YES: "
if /i not "%GO%"=="YES" exit /b
if exist "%ROOT%" (
 echo Test folder already exists. Move or rename it before running again.
 pause
 exit /b 1
)
mkdir "%SRC%" "%BAK%" "%REST%"
> "%SRC%\sample-one.txt" echo Cyber Lab sample file one.
> "%SRC%\sample-two.txt" echo Cyber Lab sample file two.
> "%SRC%\nested-sample.txt" echo Nested sample content.
robocopy "%SRC%" "%BAK%" /E /R:0 /W:0 >nul
robocopy "%BAK%" "%REST%" /E /R:0 /W:0 >nul
echo.
echo Comparing SHA-256 hashes of original and restored samples...
powershell -NoProfile -Command "$a=Get-ChildItem -LiteralPath '%SRC%' -File -Recurse | Get-FileHash -Algorithm SHA256; $b=Get-ChildItem -LiteralPath '%REST%' -File -Recurse | Get-FileHash -Algorithm SHA256; $ok=($a.Count -eq $b.Count); foreach($x in $a){$rel=$x.Path.Substring('%SRC%'.Length);$y=$b | Where-Object {$_.Path -eq ('%REST%'+$rel)};if(!$y -or $x.Hash -ne $y.Hash){$ok=$false}}; if($ok){Write-Host 'PASS: restored files match originals.' -ForegroundColor Green}else{Write-Host 'FAIL: backup/restore verification did not match.' -ForegroundColor Red}"
echo.
echo Test files remain in "%ROOT%" so you can inspect them.
echo Delete that specific test folder manually when finished.
pause
