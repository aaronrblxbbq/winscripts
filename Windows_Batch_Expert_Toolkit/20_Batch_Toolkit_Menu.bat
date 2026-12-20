@echo off
setlocal
title Batch Lab Toolkit
color 0A
:menu
cls
echo =============== BATCH LAB TOOLKIT ===============
echo Place this file in the same folder as the other scripts.
echo.
echo [1] PC Dashboard
echo [2] Network Inspector
echo [3] Connectivity Diagnostics
echo [4] Local Port Audit
echo [5] Process Explorer
echo [6] Service Audit
echo [7] Event Log Viewer
echo [8] Disk Health Check
echo [9] Backup User Folders
echo [10] File Hash Checker
echo [11] Duplicate Name Report
echo [12] Startup Inventory
echo [13] Defender Status
echo [14] Wi-Fi Profile Inventory
echo [15] Battery Report
echo [16] Storage Cleanup Review
echo [17] Hacker Terminal Simulator
echo [18] Ping Monitor
echo [19] Environment and PATH Audit
echo [Q] Quit
set /p "c=Select: "
if "%c%"=="1" call "%~dp001_PC_Dashboard.batPC_Dashboard.bat"
if "%c%"=="2" call "%~dp002_Network_Inspector.batNetwork_Inspector.bat"
if "%c%"=="3" call "%~dp003_Connectivity_Diagnostics.batConnectivity_Diagnostics.bat"
if "%c%"=="4" call "%~dp004_Local_Port_Audit.batLocal_Port_Audit.bat"
if "%c%"=="5" call "%~dp005_Process_Explorer.batProcess_Explorer.bat"
if "%c%"=="6" call "%~dp006_Service_Audit.batService_Audit.bat"
if "%c%"=="7" call "%~dp007_Event_Log_Viewer.batEvent_Log_Viewer.bat"
if "%c%"=="8" call "%~dp008_Disk_Health_Check.batDisk_Health_Check.bat"
if "%c%"=="9" call "%~dp009_Backup_User_Folders.batBackup_User_Folders.bat"
if "%c%"=="10" call "%~dp010_File_Hash_Checker.bat"
if "%c%"=="11" call "%~dp011_Duplicate_Name_Report.bat"
if "%c%"=="12" call "%~dp012_Startup_Inventory.bat"
if "%c%"=="13" call "%~dp013_Windows_Defender_Status.bat"
if "%c%"=="14" call "%~dp014_WiFi_Profile_Inventory.bat"
if "%c%"=="15" call "%~dp015_Battery_Report.bat"
if "%c%"=="16" call "%~dp016_Storage_Cleanup_Review.bat"
if "%c%"=="17" call "%~dp017_Hacker_Terminal_Simulator.bat"
if "%c%"=="18" call "%~dp018_Robust_Ping_Monitor.bat"
if "%c%"=="19" call "%~dp019_Environment_and_Path_Audit.bat"
if /i "%c%"=="q" exit /b
goto menu
