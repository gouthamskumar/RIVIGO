@echo off
echo Testing Launch.bat option 1...
echo.
echo This will:
echo 1. Generate database
echo 2. Start backend in new window
echo 3. Start frontend in new window
echo.
echo Press any key to test Launch.bat...
pause >nul

cd /d "%~dp0"
echo 1 | Launch.bat
