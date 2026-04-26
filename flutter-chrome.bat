@echo off
setlocal enabledelayedexpansion

echo.
echo ========================================
echo Launching VarsityGo Flutter on Chrome
echo ========================================
echo.

cd /d "%~dp0varsitygo_app"

if not exist pubspec.yaml (
    echo ERROR: Could not find pubspec.yaml
    pause
    exit /b 1
)

set PORT=8080
set MODE=release

if not "%1"=="" (
    if "%1"=="debug" (
        set MODE=debug
    ) else if "%1"=="profile" (
        set MODE=profile
    ) else (
        set PORT=%1
    )
)

echo Running in %MODE% mode on port %PORT%...
echo.

if "%MODE%"=="debug" (
    flutter run -d chrome --web-port=%PORT% --no-fast-start
) else if "%MODE%"=="profile" (
    flutter run -d chrome --web-port=%PORT% --profile
) else (
    flutter run -d chrome --web-port=%PORT% --release
)

pause
