::
:: Filename      : Launch.bat
:: Author        : vivek s
:: Created By    : 2025-07-27
:: Last Modified : 2025-08-10
:: Description   : Batch menu for building, testing, and running the Where Is My Bus application.
::

@echo off
setlocal enabledelayedexpansion

set MAVEN_WRAPPER=mvnw.cmd
set APP_DIR=app
set REACT_APP_DIR=react-app

echo ========================================
echo        Where Is My Bus - Build Menu
echo ========================================
echo            1. LAUNCH FULL APP
echo            2. LAUNCH FRONTEND ONLY
echo            3. LAUNCH BACKEND ONLY
echo            4. PACKAGE FULL APP
echo            0. Exit
echo ========================================
set /p choice=: 

if "%choice%"=="1" (
    python "database/src/GenerateDataBase.py"

    pushd "%REACT_APP_DIR%"
    call npm install vite --save-dev
    call npm run build
    if %ERRORLEVEL% NEQ 0 (
        echo React build failed. Aborting...
        popd
        pause
        exit /b
    )
    popd

    if exist "%REACT_APP_DIR%\dist" (
        echo React build successful. Copying files...
        rmdir /s /q "%APP_DIR%\src\main\resources\static"
        mkdir "%APP_DIR%\src\main\resources\static"
        xcopy /E /I /Y "%REACT_APP_DIR%\dist\*" "%APP_DIR%\src\main\resources\static\"
    ) else (
        echo ERROR: Build folder "%REACT_APP_DIR%\dist" not found.
        pause
        exit /b
    )

    pushd "%APP_DIR%"
    call %MAVEN_WRAPPER% spring-boot:run
    popd

    pause
    exit /b
)

 else if "%choice%"=="2" (
    pushd %REACT_APP_DIR%
    call npm run dev
    popd
    pause
    exit /b
) 
if "%choice%"=="3" (
    python "database/src/GenerateDataBase.py"
    pushd %APP_DIR%
    call %MAVEN_WRAPPER% spring-boot:run
    popd
    pause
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
