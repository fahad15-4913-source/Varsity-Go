# VarsityGo Flutter Run Helper Script
# Place this in your PowerShell profile to create a permanent alias

# Run Flutter on Chrome
function Run-FlutterChrome {
    param(
        [string]$port = "8080",
        [switch]$release
    )
    
    $args = @("-d", "chrome")
    
    if ($port) {
        $args += "--web-port=$port"
    }
    
    if ($release) {
        $args += "--release"
    }
    
    Write-Host "🚀 Running Flutter on Chrome (Port: $port)..." -ForegroundColor Green
    flutter run @args
}

# Alias for easy access
Set-Alias -Name frun -Value Run-FlutterChrome -Force
Set-Alias -Name fchr -Value Run-FlutterChrome -Force

# Also create a simple direct command
function flutter-chrome {
    flutter run -d chrome --web-port=8080
}

# Export functions for profile use
Export-ModuleMember -Function Run-FlutterChrome, flutter-chrome -Alias frun, fchr
