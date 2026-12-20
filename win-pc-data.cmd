
@echo off
title PC Information Scanner
color 0A

:MENU
cls
echo ==================================
echo        PC INFORMATION SCANNER
echo ==================================
echo.
echo [1] Computer Name
echo [2] Windows Version
echo [3] Processor Information
echo [4] Network Information
echo [5] Running Processes
echo [6] Exit
echo.
set /p choice="Select an option: "

if "%choice%"=="1" goto NAME
if "%choice%"=="2" goto WINDOWS
if "%choice%"=="3" goto CPU
if "%choice%"=="4" goto NETWORK
if "%choice%"=="5" goto PROCESSES
if "%choice%"=="6" exit

echo Invalid option!
pause
goto MENU

:NAME
cls
hostname
pause
goto MENU

:WINDOWS
cls
ver
systeminfo | findstr /B /C:"OS Name" /C:"OS Version"
pause
goto MENU

:CPU
cls
wmic cpu get name
pause
goto MENU

:NETWORK
cls
ipconfig /all
pause
goto MENU

:PROCESSES
cls
tasklist
pause
goto MENU
