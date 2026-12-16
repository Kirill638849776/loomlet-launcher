@echo off
setlocal

echo ============================================
echo  Loomlet Launcher - build
echo ============================================

where pyinstaller >nul 2>nul
if errorlevel 1 (
    echo PyInstaller not found. Install it: py -3 -m pip install pyinstaller
    exit /b 1
)

echo [1/3] Building exe with PyInstaller...
pyinstaller --onefile --windowed --uac-admin --name "LoomletLauncher" --collect-all customtkinter launcher\main.py
if errorlevel 1 (
    echo PyInstaller failed.
    exit /b 1
)

echo [2/3] Checking Inno Setup compiler...
where iscc >nul 2>nul
if errorlevel 1 (
    echo iscc not found. Install Inno Setup 6 and add it to PATH.
    exit /b 1
)

echo [3/3] Building installer...
iscc LoomletInstaller.iss
if errorlevel 1 (
    echo Inno Setup compile failed.
    exit /b 1
)

echo ============================================
echo  Done: Output\LoomletLauncher-Setup.exe
echo ============================================
endlocal
