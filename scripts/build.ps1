$ErrorActionPreference = "Stop"

Write-Host "============================================"
Write-Host " Loomlet Launcher - build"
Write-Host "============================================"

if (-not (Get-Command pyinstaller -ErrorAction SilentlyContinue)) {
    throw "PyInstaller not found. Run: py -3 -m pip install pyinstaller"
}

Write-Host "[1/3] Building exe with PyInstaller..."
pyinstaller --onefile --windowed --uac-admin --name "LoomletLauncher" --collect-all customtkinter launcher\main.py

Write-Host "[2/3] Checking Inno Setup compiler..."
if (-not (Get-Command iscc -ErrorAction SilentlyContinue)) {
    throw "iscc not found. Install Inno Setup 6 and add it to PATH."
}

Write-Host "[3/3] Building installer..."
iscc LoomletInstaller.iss

Write-Host "============================================"
Write-Host " Done: Output\LoomletLauncher-Setup.exe"
Write-Host "============================================"
