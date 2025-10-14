@echo off
setlocal enabledelayedexpansion
title Where Is My Bus Launcher

:menu
cls
echo ==================================================
echo          WHERE IS MY BUS - LAUNCHER
echo ==================================================
echo.
echo [1] Start Both Servers
echo [2] Start Backend Only
echo [3] Start Frontend Only
echo [4] Exit
echo.
echo ==================================================
set /p choice="Enter your choice (1-4): "

if "%choice%"=="1" goto both
if "%choice%"=="2" goto backend
if "%choice%"=="3" goto frontend
if "%choice%"=="4" goto end

echo Invalid choice!
timeout /t 2 >nul
goto menu

:both
cls
echo.
echo Starting both servers...
echo.

echo [Step 1/3] Generating database...
cd database\src
python GenerateDataBase.py >nul 2>&1
cd ..\..
echo Database ready!
echo.

echo [Step 2/3] Starting Backend...
start "Backend" cmd /k "cd /d C:\Users\gouth\OneDrive\Desktop\Git\where-is-my-bus\app && mvnw.cmd spring-boot:run"
timeout /t 2 >nul
echo Backend starting at http://localhost:8080
echo.

echo [Step 3/3] Starting Frontend...
start "Frontend" cmd /k "cd /d C:\Users\gouth\OneDrive\Desktop\Git\where-is-my-bus\react-app && npm run dev"
echo Frontend starting at http://localhost:5173
echo.
echo ==================================================
echo SUCCESS! Both servers started.
echo ==================================================
echo.
echo Press any key to return to menu...
pause >nul
goto menu

:backend
cls
echo.
echo Starting Backend...
cd database\src
python GenerateDataBase.py >nul 2>&1
cd ..\..
start "Backend" cmd /k "cd /d C:\Users\gouth\OneDrive\Desktop\Git\where-is-my-bus\app && mvnw.cmd spring-boot:run"
echo.
echo Backend starting at http://localhost:8080
echo.
pause
goto menu

:frontend
cls
echo.
echo Starting Frontend...
start "Frontend" cmd /k "cd /d C:\Users\gouth\OneDrive\Desktop\Git\where-is-my-bus\react-app && npm run dev"
echo.
echo Frontend starting at http://localhost:5173
echo.
pause
goto menu

:end
echo.
echo Goodbye!
timeout /t 1 >nul
exit
