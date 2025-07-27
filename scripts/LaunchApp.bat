@echo off
echo Compiling Java files...

cd ../app

if not exist "generated" mkdir generated

javac -d generated -cp lib/sqlite-jdbc-3.50.3.0.jar src\*.java

IF %ERRORLEVEL% NEQ 0 (
    echo Compilation failed. Fix errors and try again.
    pause
    exit /b
)

echo Running program...

java -cp "generated;lib/sqlite-jdbc-3.50.3.0.jar" Main

pause
