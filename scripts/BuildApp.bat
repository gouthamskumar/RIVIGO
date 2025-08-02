::
:: Filename      : BuildApp.bat
:: Author        : Ananthu Sunil
:: Created By    : 2025-07-27
:: Last Modified : 2025-08-02
:: Description   : Batch menu for building, testing, and running the Where Is My Bus application.
::

@echo off
setlocal enabledelayedexpansion

set MAVEN_WRAPPER=..\app\mvnw.cmd
set APP_DIR=..\app

echo ========================================
echo        Where Is My Bus - Build Menu
echo ========================================
echo            1. LAUNCH APPLICATION
echo            2. UNIT TESTS
echo            3. VERIFY
echo            4. PACKAGE
echo            5. GENERATE DATABASE
echo            0. Exit
echo ========================================
set /p choice=: 

if "%choice%"=="1" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% clean compile exec:java
    popd
    pause
    exit /b
) else if "%choice%"=="2" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% test
    popd
    pause
    exit /b
) else if "%choice%"=="3" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% verify
    pause
    popd
    exit /b
) else if "%choice%"=="4" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% package
    pause
    popd
    exit /b
) else if "%choice%"=="5" (
    python "../database/src/generate_db.py"
    pause
    echo Database generated successfully.
    exit /b
) else if "%choice%"=="0" (
    echo Exiting...
    exit /b
) else (
    echo Invalid choice. Exiting.
    exit /b
)
