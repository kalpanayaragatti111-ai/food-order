@echo off
setlocal
cd /d "%~dp0"

set "MYSQL_EXE=mysql"
where mysql >nul 2>&1
if errorlevel 1 (
    if exist "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" (
        set "MYSQL_EXE=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
    ) else (
        echo [ERROR] mysql.exe not found. Please run db\schema.sql in MySQL Workbench.
        pause
        exit /b 1
    )
)

echo Importing db\schema.sql into MySQL (user: root)...
"%MYSQL_EXE%" -u root -p < "db\schema.sql"
if errorlevel 1 (
    echo [ERROR] Failed to import schema.sql. Check your MySQL password and server status.
) else (
    echo [SUCCESS] Database food_delivery_tracker_db created with sample data!
)
pause
