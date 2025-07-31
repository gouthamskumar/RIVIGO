@echo off
setlocal enabledelayedexpansion

set MAVEN_WRAPPER=..\app\mvnw.cmd
set APP_DIR=..\app

echo ========================================
echo        Where Is My Bus - Build Menu
echo ========================================
echo            1. COMPILE
echo            2. RUN
echo            3. COMPILE AND RUN
echo            4. UNIT TESTS
echo            5. VERIFY
echo            6. PACKAGE
echo            7. GENERATE DATABASE
echo            0. Exit
echo ========================================
set /p choice=: 

if "%choice%"=="1" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% compile
    popd
    pause
    exit /b
) else if "%choice%"=="2" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% exec:java
    popd
    pause
    exit /b
) else if "%choice%"=="3" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% clean compile exec:java
    popd
    pause
    exit /b
) else if "%choice%"=="4" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% test
    popd
    pause
    exit /b
) else if "%choice%"=="5" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% verify
    pause
    popd
    exit /b
) else if "%choice%"=="6" (
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% package
    pause
    popd
    exit /b
) else if "%choice%"=="7" (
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
