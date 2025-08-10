::
:: Filename      : BuildApp.bat
:: Author        : Ananthu Sunil
:: Created By    : 2025-07-27
:: Last Modified : 2025-08-03
:: Description   : Batch menu for building, testing, and running the Where Is My Bus application.
::

@echo off
setlocal enabledelayedexpansion

set MAVEN_WRAPPER=mvnw.cmd
set APP_DIR=app

echo ========================================
echo        Where Is My Bus - Build Menu
echo ========================================
echo            1. LAUNCH APPLICATION
echo            2. UNIT TESTS
echo            3. VERIFY
echo            4. PACKAGE
echo            0. Exit
echo ========================================
set /p choice=: 

if "%choice%"=="1" (
    python "database/src/GenerateDataBase.py"
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% spring-boot:run
    popd
    pause
    exit /b
) else if "%choice%"=="2" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% clean test
    popd
    pause
    exit /b
) else if "%choice%"=="3" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% clean verify
    pause
    popd
    exit /b
) else if "%choice%"=="4" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% clean package -DskipTests
    pause
    popd
    exit /b
)  else if "%choice%"=="0" (
    echo Exiting...
    exit /b
) else (
    echo Invalid choice. Exiting.
    exit /b
)
