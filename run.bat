@echo off
setlocal
cd /d "%~dp0"

dir /b "lib\mysql-connector*.jar" >nul 2>&1
if errorlevel 1 (
    echo [ERROR] MySQL Connector/J JAR not found in lib\ folder.
    echo Place mysql-connector-j-*.jar inside: %cd%\lib\
    pause
    exit /b 1
)

if "%DB_USER%"=="" set "DB_USER=root"
if "%DB_PASSWORD%"=="" (
    set /p DB_PASSWORD=Enter MySQL password for user '%DB_USER%': 
)

if not exist "out\AppServer.class" (
    echo Compiling Java sources...
    if not exist "out" mkdir out
    javac -cp "lib/*" -d out src\DBConnection.java src\JsonUtil.java src\AppServer.java
    if errorlevel 1 (
        echo [ERROR] Compilation failed.
        pause
        exit /b 1
    )
)

echo Starting Food Delivery Order Tracker at http://localhost:8080 ...
start "" /min cmd /c "timeout /t 2 /nobreak >nul & start http://localhost:8080"
java -cp "out;lib/*" AppServer
pause
