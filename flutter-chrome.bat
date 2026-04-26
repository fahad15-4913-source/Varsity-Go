@echo off
REM VarsityGo Flutter - Run on Chrome
REM Default: Release mode (stable, no debugger issues)
REM Usage: flutter-chrome.bat [mode] [port]
REM   flutter-chrome.bat              (release mode, port 8080)
REM   flutter-chrome.bat debug        (debug mode with workaround)
REM   flutter-chrome.bat 9000         (release mode, port 9000)

setlocal enabledelayedexpansion

set MODE=release
set PORT=8080

if not "%1"=="" (
    if /i "%1"=="debug" (
        set MODE=debug
    ) else if /i "%1"=="profile" (
        set MODE=profile
    ) else (
        set PORT=%1
    )
)

if not "%2"=="" (
    set PORT=%2
)

echo.
echo ========================================
echo 🚀 Running Flutter on Chrome
echo Mode: %MODE%
echo Port: %PORT%
echo ========================================
echo.

cd /d "%~dp0"

if /i "%MODE%"=="debug" (
    echo Running in DEBUG mode...
    flutter run -d chrome --web-port=%PORT% --no-fast-start
) else if /i "%MODE%"=="profile" (
    echo Running in PROFILE mode...
    flutter run -d chrome --web-port=%PORT% --profile
) else (
    echo Running in RELEASE mode (recommended)...
    flutter run -d chrome --web-port=%PORT% --release
)

pause
