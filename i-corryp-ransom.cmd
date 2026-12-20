
:DECRYPT
@echo off
setlocal EnableDelayedExpansion

set "LAB=%~dp0Ransomware_Demo_Lab"
set "VAULT=%LAB%\Vault"
set "BACKUP=%LAB%\Backup"

echo.
echo ==========================================
echo          RENCRYPT RECOVERY TOOL
echo ==========================================
echo.
echo All demonstration files will be restored.
echo.
set /p "ANSWER=Type YES to continue: "

if /i not "!ANSWER!"=="YES" (
    echo Recovery cancelled.
    pause
    exit /b
)

echo.
echo Recovering files...

for /r "%BACKUP%" %%F in (*) do (
    set "REL=%%F"
    set "REL=!REL:%BACKUP%\=!"
    set "DEST=%VAULT%\!REL!"

    for %%D in ("!DEST!") do (
        if not exist "%%~dpD" mkdir "%%~dpD"
    )

    copy /y "%%F" "!DEST!" >nul
    echo [RESTORED] !REL!
)

echo.
echo ==========================================
echo       ALL FILES RECOVERED!
echo ==========================================
echo.
pause
