# AbletonMCP – Komplettes Setup-Paket (Windows · Ableton Live 12)

Dieses Paket verbindet **Claude** mit **Ableton Live 12**, sodass Claude in Ableton
Spuren anlegen, MIDI-Clips mit Noten erzeugen, Clips abfeuern, Tempo setzen und
Instrumente/Effekte laden kann. Während Claude Begleitung/Akkorde liefert, kannst
**du live auf deinem USB-Keyboard dazu spielen**.

> ⚠️ Wichtig: AbletonMCP muss auf **demselben Rechner wie Ableton** laufen.
> Führe die folgenden Schritte also auf deinem **Musik-PC** aus (dort, wo Ableton
> und das USB-Keyboard angeschlossen sind) – nicht auf einem anderen Rechner.

---

## Inhalt dieses Pakets

```
AbletonMCP-Setup\
├── README.md                          ← diese Anleitung
├── Numark-PartyMix-Setup.md           ← Numark Party Mix in Ableton einbinden
├── NUX-DP2000-Setup.md                ← NUX DP-2000 Drum-Pad in Ableton einbinden
├── MIDI-Clips\                         ← fertige Clips (Drums, Bass, Akkorde, Lead)
├── AbletonMCP_Remote_Script\
│   └── __init__.py                    ← das Remote-Script für Ableton (Original)
└── config\
    └── claude_desktop_config.json     ← fertige Config für Claude Desktop
```

> 🎛️ **Numark Party Mix?** Die Einrichtung dieses USB-DJ-Controllers in Ableton
> (MIDI-Mapping von Fadern/Pads/Crossfader) steht in **Numark-PartyMix-Setup.md**.

---

## Überblick: So funktioniert es

```
   Claude (Code oder Desktop)
        │  MCP
   MCP-Server  "ableton-mcp"  (Python, via uvx)
        │  TCP-Socket  localhost:9877
   Remote-Script "AbletonMCP"  ──►  läuft IN Ableton Live 12
```

Es gibt **zwei Bausteine**, die du installierst:
1. Den **MCP-Server** (`ableton-mcp`, Python-Paket) – redet mit Claude.
2. Das **Remote-Script** in Ableton – empfängt die Befehle und führt sie aus.

---

## Schritt 0 – Voraussetzungen (auf dem Musik-PC)

Du brauchst dreierlei. Prüfe der Reihe nach in PowerShell:

### a) Python 3.8+
```powershell
python --version
```
Falls Fehler/„nicht gefunden": Python von https://www.python.org/downloads/ installieren
und beim Installer **„Add python.exe to PATH" anhaken**.

### b) uv / uvx (Paketmanager, startet den MCP-Server)
```powershell
uv --version
```
Falls nicht vorhanden, installieren (offizieller Befehl):
```powershell
powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
```
Danach PowerShell **neu öffnen** und `uv --version` erneut prüfen.

### c) Claude (eines davon)
- **Claude Code** (CLI) – das, womit wir gerade arbeiten, oder
- **Claude Desktop** (App)

---

## Schritt 1 – Remote-Script in Ableton installieren

Ableton Live 12 muss das mitgelieferte Script `AbletonMCP_Remote_Script\__init__.py`
finden. Lege dazu einen Ordner namens **`AbletonMCP`** an und kopiere die Datei hinein.

**Empfohlener Pfad (User Remote Scripts – kein Admin nötig, übersteht Updates):**

```
C:\Users\<DEIN-BENUTZER>\AppData\Roaming\Ableton\Live 12.x.x\Preferences\User Remote Scripts\AbletonMCP\__init__.py
```

Ersetze `12.x.x` durch deine genaue Version (z. B. `Live 12.1.5`).
Schnellbefehl in PowerShell (passt den Pfad automatisch an, falls eindeutig):

```powershell
# Quelle = dieses Paket (ggf. anpassen, wenn du es woanders hin kopiert hast)
$src = "$PSScriptRoot\AbletonMCP_Remote_Script\__init__.py"
if (-not (Test-Path $src)) { $src = ".\AbletonMCP_Remote_Script\__init__.py" }

# Ziel: User Remote Scripts der gefundenen Live-12-Installation
$prefRoot = Get-ChildItem "$env:APPDATA\Ableton" -Directory |
    Where-Object Name -match "Live 12" | Select-Object -First 1
if (-not $prefRoot) { Write-Host "Kein 'Live 12'-Ordner in %APPDATA%\Ableton gefunden – Ableton einmal starten und schließen."; return }

$dest = Join-Path $prefRoot.FullName "Preferences\User Remote Scripts\AbletonMCP"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item $src -Destination $dest -Force
Write-Host "Kopiert nach: $dest"
```

> Alternativ (nur falls der User-Pfad nicht klappt) geht auch:
> `C:\ProgramData\Ableton\Live 12 Suite\Resources\MIDI Remote Scripts\AbletonMCP\` –
> dafür brauchst du aber Admin-Rechte.

---

## Schritt 2 – Control Surface in Ableton aktivieren

1. Ableton Live 12 **starten** (bzw. neu starten, falls es lief).
2. **Einstellungen** öffnen (`Strg + ,`).
3. Reiter **„Link, Tempo & MIDI"**.
4. Bei einem freien **Control Surface**-Slot im Dropdown **„AbletonMCP"** wählen.
5. **Input** und **Output** beide auf **„None"** stellen.
6. Einstellungen schließen.

Wenn „AbletonMCP" nicht im Dropdown auftaucht: Pfad aus Schritt 1 prüfen
(Ordnername muss exakt `AbletonMCP` sein, Datei exakt `__init__.py`) und Ableton neu starten.

---

## Schritt 3 – MCP-Server mit Claude verbinden

### Variante A – Claude Code (CLI)  ← empfohlen, da du das schon nutzt
Auf dem Musik-PC in einem Terminal:
```powershell
claude mcp add --transport stdio AbletonMCP uvx ableton-mcp
```
Prüfen:
```powershell
claude mcp list
```
Danach Claude Code in dem Projekt starten – AbletonMCP-Tools stehen dann zur Verfügung.

### Variante B – Claude Desktop (App)
1. Claude Desktop öffnen → **Einstellungen → Entwickler → Edit Config**
   (öffnet `claude_desktop_config.json`).
2. Inhalt aus `config\claude_desktop_config.json` (in diesem Paket) einfügen.
   Falls schon andere `mcpServers` existieren, nur den `"AbletonMCP"`-Block ergänzen:
   ```json
   {
       "mcpServers": {
           "AbletonMCP": {
               "command": "uvx",
               "args": ["ableton-mcp"]
           }
       }
   }
   ```
3. Claude Desktop **komplett neu starten**.

---

## Schritt 4 – Verbindung testen

1. Ableton Live 12 läuft, „AbletonMCP" ist als Control Surface aktiv (Schritt 2).
2. Claude (Code oder Desktop) ist mit dem MCP-Server verbunden (Schritt 3).
3. Sag Claude z. B.:
   > „Hol dir die Session-Infos aus Ableton."

   Beim ersten Mal lädt `uvx` kurz das Paket (etwas Wartezeit). Wenn Claude die
   Session-Infos zurückmeldet → **Verbindung steht.** 🎉

Erste Spielideen:
- „Leg eine MIDI-Spur an und schreib eine 4-Takt-Akkordfolge in C-Dur."
- „Lade ein Piano aus dem Browser auf diese Spur."
- „Setz das Tempo auf 90 BPM und starte die Wiedergabe."

Dann armst du **deine eigene Spur** für das USB-Keyboard und spielst zur Begleitung mit.

---

## Dein USB-Keyboard zum Mitspielen einrichten

1. In Ableton eine **zweite MIDI-Spur** anlegen.
2. Im **MIDI From**-Feld der Spur dein Keyboard wählen (oder „All Ins").
3. Den **Arm-/Aufnahme-Button** der Spur aktivieren (roter Punkt) → Spur „hört" das Keyboard.
4. Ein Instrument (z. B. Piano/Synth) auf die Spur ziehen.
5. Claude startet die Begleitung, du spielst live dazu.

> Tipp bei schwacher CPU: einfache Instrumente nutzen (z. B. das integrierte
> „Grand Piano" sparsam, oder schlanke Synths), Sample-Rate in den Audio-Settings
> nicht zu hoch, und „Buffer Size" etwas größer stellen, falls es knackt.

---

## Was Claude in Ableton steuern kann (Befehlsumfang)

Über das Remote-Script (Port **9877**) stehen u. a. zur Verfügung:

| Bereich        | Befehle |
|----------------|---------|
| Session/Info   | `get_session_info`, `get_track_info`, `get_arrangement_clips` |
| Spuren         | `create_midi_track`, `set_track_name` |
| Clips & Noten  | `create_clip`, `create_audio_clip`, `add_notes_to_clip`, `set_clip_name`, `duplicate_session_clip_to_arrangement` |
| Wiedergabe     | `fire_clip`, `stop_clip`, `start_playback`, `stop_playback`, `set_tempo`, `set_current_song_time` |
| Ansicht        | `switch_to_arrangement_view` |
| Browser/Laden  | `load_browser_item`, `get_browser_item`, `get_browser_categories`, `get_browser_items`, `get_browser_tree`, `get_browser_items_at_path` |

---

## Was NICHT geht (ehrliche Grenzen)

- **Kein Echtzeit-Jammen Note für Note.** Claude arbeitet in Schritten und „hört"
  dein Live-Spiel nicht beat-genau mit. Claude liefert Begleitung/Clips – das
  Timing-genaue Reagieren auf jede deiner Noten in Echtzeit ist nicht möglich.
- **Nur lokal.** Claude und Ableton müssen auf demselben Rechner (bzw. Netzwerk)
  laufen – wegen der Socket-Verbindung auf `localhost:9877`.
- **Drittanbieter-Tool.** AbletonMCP ist Open Source, nicht von Ableton selbst.

---

## Troubleshooting

| Problem | Lösung |
|--------|--------|
| „AbletonMCP" fehlt im Control-Surface-Dropdown | Ordner-/Dateiname prüfen (`AbletonMCP\__init__.py`), Ableton neu starten |
| Claude meldet „Verbindung fehlgeschlagen" | Läuft Ableton? Ist das Control Surface aktiv? Port 9877 evtl. durch Firewall blockiert → in der Windows-Firewall für Python/uv freigeben |
| `uvx` nicht gefunden | uv installieren (Schritt 0b), PowerShell neu öffnen |
| `python` nicht gefunden | Python installieren, „Add to PATH" anhaken |
| Erster Befehl dauert lange | Normal: `uvx` lädt beim ersten Start das Paket herunter |
| Nach Ableton-Update weg | Remote-Script erneut in den (neuen) `Live 12.x.x`-Ordner kopieren |

---

## Quellen

- AbletonMCP (Original-Repo): https://github.com/ahujasid/ableton-mcp
- Setup-Guide Claude Code (2026): https://mcp.harishgarg.com/use/ableton-live/mcp-server/with/claude-code
- uv (Paketmanager): https://docs.astral.sh/uv/getting-started/installation/
