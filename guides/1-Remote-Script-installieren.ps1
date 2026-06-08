# =====================================================================
#  AbletonMCP – Schritt 1: Remote-Script in Ableton Live 12 einrichten
#  Auf dem MUSIK-PC ausführen (dort, wo Ableton installiert ist).
#  Rechtsklick auf diese Datei -> "Mit PowerShell ausfuehren"
#  oder im Terminal:  powershell -ExecutionPolicy Bypass -File .\1-Remote-Script-installieren.ps1
# =====================================================================

Write-Host "== AbletonMCP Remote-Script Installer ==" -ForegroundColor Cyan

# Quelle (Remote-Script aus diesem Paket)
$src = Join-Path $PSScriptRoot "AbletonMCP_Remote_Script\__init__.py"
if (-not (Test-Path $src)) {
    Write-Host "FEHLER: __init__.py nicht gefunden unter $src" -ForegroundColor Red
    Write-Host "Stelle sicher, dass du dieses Skript aus dem entpackten Paket-Ordner startest." -ForegroundColor Yellow
    return
}

# Live-12-Preferences-Ordner in %APPDATA%\Ableton suchen
$prefRoot = Get-ChildItem "$env:APPDATA\Ableton" -Directory -ErrorAction SilentlyContinue |
    Where-Object Name -match "Live 12" | Sort-Object Name -Descending | Select-Object -First 1

if (-not $prefRoot) {
    Write-Host "Kein 'Live 12'-Ordner in %APPDATA%\Ableton gefunden." -ForegroundColor Red
    Write-Host "-> Ableton Live 12 einmal starten und wieder schliessen, dann dieses Skript erneut ausfuehren." -ForegroundColor Yellow
    return
}

Write-Host "Gefundene Live-Version: $($prefRoot.Name)" -ForegroundColor Green

$dest = Join-Path $prefRoot.FullName "Preferences\User Remote Scripts\AbletonMCP"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item $src -Destination $dest -Force

Write-Host ""
Write-Host "ERFOLG! Remote-Script kopiert nach:" -ForegroundColor Green
Write-Host "   $dest\__init__.py"
Write-Host ""
Write-Host "Naechste Schritte:" -ForegroundColor Cyan
Write-Host "  2. Ableton Live 12 starten -> Einstellungen (Strg+,) -> 'Link, Tempo & MIDI'"
Write-Host "  3. Control Surface auf 'AbletonMCP' setzen, Input/Output beide auf 'None'"
Write-Host "  4. MCP-Server verbinden (siehe README.md, Schritt 3)"
