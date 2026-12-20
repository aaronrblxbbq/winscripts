
@echo off
setlocal
title RENCRYPT - Ransomware Simulator
color 0C

set "LAB=%~dp0Ransomware_Demo_Lab"
set "VAULT=%LAB%\Vault"
set "BACKUP=%LAB%\Backup"

if exist "%LAB%" (
    echo Demo folder already exists.
    echo Please rename or remove Ransomware_Demo_Lab first.
    pause
    exit /b
)

mkdir "%VAULT%"
mkdir "%BACKUP%"

echo Creating fictional victim files...

echo This is sample document 1. > "%VAULT%\Document1.txt"
echo This is sample document 2. > "%VAULT%\Document2.txt"
echo This is sample document 3. > "%VAULT%\Document3.txt"

copy "%VAULT%\Document1.txt" "%BACKUP%\" >nul
copy "%VAULT%\Document2.txt" "%BACKUP%\" >nul
copy "%VAULT%\Document3.txt" "%BACKUP%\" >nul

echo.
echo ==========================================
echo          RENCRYPT SIMULATOR
echo ==========================================
echo.
echo [!] SIMULATED RANSOMWARE DETECTED
echo.
timeout /t 2 >nul

echo Encrypting demonstration files...

for %%F in ("%VAULT%\*.txt") do (
    ren "%%F" "%%~nxF.locked"
    echo [LOCKED] %%~nxF
    timeout /t 1 >nul
)

echo.
echo ==========================================
echo             YOUR FILES ARE LOCKED
echo ==========================================
echo.
echo This is a harmless simulation.
echo Your real personal files are untouched.
echo.
echo Type YES to decrypt your demonstration files.
echo.

set /p "ANSWER=DECRYPTION KEY: "

if /i not "%ANSWER%"=="YES" goto WRONG

echo.
echo Starting simulated decryption...
timeout /t 2 >nul

copy "%BACKUP%\Document1.txt" "%VAULT%\" >nul
copy "%BACKUP%\Document2.txt" "%VAULT%\" >nul
copy "%BACKUP%\Document3.txt" "%VAULT%\" >nul

del "%VAULT%\*.locked" 2>nul

echo.
echo ==========================================
echo        DECRYPTION SUCCESSFUL!
echo ==========================================
echo.
echo All demonstration files have been restored.
echo.
pause
exit /b

:WRONG
echo.
echo Incorrect answer!
echo Run the script again to restart the demonstration.
pause
exit /b

