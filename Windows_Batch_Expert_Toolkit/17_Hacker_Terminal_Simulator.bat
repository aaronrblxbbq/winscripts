@echo off
setlocal
title CYBER LAB - Simulation
color 0A
echo [SIMULATION] Initializing fictional security console...
timeout /t 1 >nul
for %%S in (Loading_modules Checking_local_environment Starting_demo_session) do (
  echo [*] %%S...
  timeout /t 1 >nul
)
echo.
echo [SIMULATION] No systems were accessed. No data was changed.
echo Demo complete.
pause
