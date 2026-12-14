
@echo off
cd /d "%~dp0"

echo Starting KnowVault...

if not exist config.properties (
    echo config.properties is missing!
    pause
    exit /b
)

start "KnowVault Server" /min java -jar "%~dp0dist\KnowVault.jar"

timeout /t 4 /nobreak >nul

where msedge >nul 2>nul
if %errorlevel%==0 (
    start "" msedge --app=http://localhost:8080
    exit /b
)

where chrome >nul 2>nul
if %errorlevel%==0 (
    start "" chrome --app=http://localhost:8080
    exit /b
)

start "" http://localhost:8080
