# VarsityGo Flutter - Easy Launch Script
# Place this file in the parent directory (alongside varsitygo_app folder)
# Usage: .\run-flutter.ps1 [debug|profile|port]

param(
    [string]$Mode = "release",
    [string]$Port = "8080"
)

# Validate mode
if ($Mode -notin @("release", "debug", "profile")) {
    # If first param is a number, treat it as port
    if ($Mode -match '^\d+$') {
        $Port = $Mode
        $Mode = "release"
    }
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "🚀 VarsityGo Flutter - Chrome Launcher" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Mode: $Mode" -ForegroundColor Green
Write-Host "Port: $Port" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Cyan

# Change to varsitygo_app directory
Push-Location ".\varsitygo_app"

if (-not (Test-Path "pubspec.yaml")) {
    Write-Host "❌ ERROR: pubspec.yaml not found!" -ForegroundColor Red
    Write-Host "Please run this script from the parent directory of varsitygo_app" -ForegroundColor Red
    Pop-Location
    exit 1
}

Write-Host "✅ Found Flutter project`n" -ForegroundColor Green

# Build the flutter run command
$cmd = "flutter run -d chrome --web-port=$Port"

switch ($Mode) {
    "debug" {
        Write-Host "Running in DEBUG mode (hot reload enabled)...`n" -ForegroundColor Yellow
        $cmd += " --no-fast-start"
    }
    "profile" {
        Write-Host "Running in PROFILE mode...`n" -ForegroundColor Yellow
        $cmd += " --profile"
    }
    default {
        Write-Host "Running in RELEASE mode (recommended)...`n" -ForegroundColor Yellow
        $cmd += " --release"
    }
}

# Execute
Invoke-Expression $cmd

Pop-Location
