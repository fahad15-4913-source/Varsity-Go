# 🚀 VarsityGo Flutter - Chrome Setup Guide

Your Flutter project is now fully configured to run on Chrome from **anywhere**!

---

## **✅ Fixed: Directory Navigation Issue**

**Problem:** Had to navigate to `varsitygo_app` folder first  
**Solution:** Batch files now auto-navigate! Run from parent directory directly.

---

## **🎯 Quickest Way to Run**

### Option 1: Double-click the Batch File (Easiest!)
1. Navigate to: `C:\Users\USER\Downloads\Telegram Desktop\varsitygo_app\`
2. **Double-click** `flutter-chrome.bat`
3. ✅ App launches automatically on Chrome at `http://127.0.0.1:8080`

**That's it!** No terminal navigation needed!

---

## **Option 2: VS Code (F5 Launch)**

1. Open the varsitygo_app project folder in VS Code
2. Press **`F5`** or `Ctrl+Shift+D`
3. Select **"Flutter (Chrome) - Release"** from dropdown
4. ✅ App launches on Chrome

---

## **Option 3: Terminal Commands**

### From Parent Directory (Parent folder):
```powershell
cd "c:\Users\USER\Downloads\Telegram Desktop\varsitygo_app"
.\flutter-chrome.bat
```

### From Project Directory (varsitygo_app folder):
```powershell
cd "c:\Users\USER\Downloads\Telegram Desktop\varsitygo_app\varsitygo_app"
flutter run -d chrome --web-port=8080 --release
```

---

## **Advanced: Run Modes**

### Release Mode (Default - Recommended)
```bash
.\flutter-chrome.bat
```
✅ Fastest, most stable, production-ready

### Debug Mode (With Hot Reload)
```bash
.\flutter-chrome.bat debug
```
Press `r` for hot reload, `R` for hot restart, `q` to quit

### Profile Mode (Performance Analysis)
```bash
.\flutter-chrome.bat profile
```
For profiling and performance testing

### Custom Port
```bash
.\flutter-chrome.bat 9000
```
Runs on port 9000 instead of 8080

---

## **Option 4: PowerShell Function (Optional)**

### Setup (One-time):
```powershell
code $PROFILE
```

Add this to your PowerShell profile:
```powershell
# VarsityGo Flutter Launcher
function frun {
    param([string]$Mode = "release", [string]$Port = "8080")
    if ($Mode -match '^\d+$') { $Port = $Mode; $Mode = "release" }
    Push-Location "C:\Users\USER\Downloads\Telegram Desktop\varsitygo_app\varsitygo_app"
    flutter run -d chrome --web-port=$Port --$Mode
    Pop-Location
}
Set-Alias -Name fchr -Value frun -Force
```

### Usage:
```powershell
frun                  # Release mode, port 8080
frun 9000             # Release mode, port 9000
frun debug            # Debug mode with hot reload
```

---

## **Project Structure**

```
varsitygo_app/                          (Parent directory)
├── flutter-chrome.bat                  ← ⭐ Main launcher (from any terminal)
├── run-flutter.ps1                     ← PowerShell launcher
├── FLUTTER_CHROME_SETUP.md             ← This file (in varsitygo_app subfolder)
└── varsitygo_app/                      (Flutter project)
    ├── pubspec.yaml
    ├── .vscode/
    │   └── launch.json                 ← VS Code debug configs
    ├── lib/
    ├── assets/
    └── ...
```

---

## **Quick Reference Table**

| Task | Command | Where to Run |
|------|---------|-------------|
| **Launch (easiest)** | Double-click `flutter-chrome.bat` | Parent folder |
| **Terminal (release)** | `.\flutter-chrome.bat` | Parent folder |
| **Terminal (debug)** | `.\flutter-chrome.bat debug` | Parent folder |
| **Terminal (custom port)** | `.\flutter-chrome.bat 9000` | Parent folder |
| **Direct flutter cmd** | `flutter run -d chrome --release` | varsitygo_app folder |
| **VS Code F5** | Press F5 → Select release config | VS Code |
| **PowerShell alias** | `frun` | Anywhere (after setup) |

---

## **Browser Access**

Once running, your app is at:
- **Default:** `http://127.0.0.1:8080`
- **Custom Port:** `http://127.0.0.1:<port>`

Example: `http://127.0.0.1:9000`

---

## **Features**

✅ **Auto Directory Navigation** - No need to cd into varsitygo_app  
✅ **Multiple Run Modes** - Release, Debug, Profile  
✅ **Custom Ports** - Change port easily  
✅ **Hot Reload** - Debug mode supports hot reload (r command)  
✅ **Cross-Platform Configs** - Works with Windows, Android, iOS in `.vscode/launch.json`  

---

## **Troubleshooting**

### "flutter command not found"
Make sure Flutter is in your PATH:
```powershell
flutter --version
```

### "Chrome not found"
Ensure Chrome is installed:
```powershell
where chrome
```

### "Port 8080 already in use"
Use a different port:
```powershell
.\flutter-chrome.bat 9000
```

### "WebSocket connection failed" (Rare)
Use release mode (default):
```powershell
.\flutter-chrome.bat
```

### "pubspec.yaml not found"
Make sure you're in the correct directory:
- ✅ Correct: `C:\Users\USER\Downloads\Telegram Desktop\varsitygo_app\`
- ❌ Wrong: `C:\Users\USER\Downloads\Telegram Desktop\varsitygo_app\varsitygo_app\`

---

## **All Set! 🎉**

### **Recommended Starting Point:**
```powershell
.\flutter-chrome.bat
```

Then access: **`http://127.0.0.1:8080`**

**Enjoy building with VarsityGo!** 🚀
