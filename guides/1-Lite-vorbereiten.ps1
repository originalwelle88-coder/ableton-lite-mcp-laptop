# 1-Lite-vorbereiten.ps1
# Oeffnet die offiziellen Ableton-Seiten zum Einloesen des Lite-Codes und zum
# Download von Live 12, und startet auf Wunsch den ASIO4ALL-Installer.
# Laedt/cracked NICHTS - nur Hilfestellung fuer die legalen, manuellen Schritte.

$ErrorActionPreference = "SilentlyContinue"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "=== Ableton Live 12 Lite - Vorbereitung ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Schritt A: Lite-Lizenzcode bereithalten (von Numark Party Mix oder Keyboard)."
Write-Host "Schritt B: Es oeffnen sich gleich die Ableton-Seiten:"
Write-Host "  1) Login/Konto   2) Code einloesen   3) Live 12 Download"
Write-Host ""

Start-Process "https://www.ableton.com/en/login/"
Start-Process "https://www.ableton.com/en/redeem/"
Start-Process "https://www.ableton.com/en/download/"
Write-Host "-> Browser-Seiten geoeffnet." -ForegroundColor Green
Write-Host ""

# ASIO4ALL anbieten
$asio = Join-Path $here "Tools\ASIO4ALL_2_20_1.exe"
if (Test-Path $asio) {
    $ans = Read-Host "ASIO4ALL jetzt installieren? (fuer niedrige Latenz auf diesem Laptop) [j/N]"
    if ($ans -eq "j" -or $ans -eq "J") {
        Write-Host "Starte ASIO4ALL-Installer..." -ForegroundColor Green
        Start-Process $asio
    } else {
        Write-Host "Uebersprungen. Liegt bereit unter: $asio"
    }
} else {
    Write-Host "Hinweis: ASIO4ALL nicht in Tools\ gefunden."
}

Write-Host ""
Write-Host "Naechste Schritte stehen in: ABLETON-LIVE-12-LITE-EINRICHTUNG.md" -ForegroundColor Cyan
Write-Host "(Audio-Settings = Schritt 4, MIDI-Geraete = Schritt 5, Clips = Schritt 6)"
