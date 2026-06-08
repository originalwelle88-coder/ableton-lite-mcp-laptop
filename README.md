# Ableton Live Lite + AbletonMCP auf einem schwachen Windows-Laptop

Komplettes Setup-Paket, um **Ableton Live Lite** auf einem leistungsschwachen Windows-Laptop
zum Laufen zu bringen – inklusive Audio-/MIDI-Konfiguration, Einbindung von USB-Hardware
(Keyboard, DJ-Controller, Drum-Pad), fertigen MIDI-Clips und der **AbletonMCP**-Anbindung,
über die **Claude** Spuren anlegen, Instrumente laden und Clips erzeugen kann.

Alle Anleitungen sind auf **Deutsch**.

---

## Warum dieses Repo?

Dieses Paket ist beim schrittweisen Einrichten auf echter (schwacher) Hardware entstanden.
Die wichtigsten Erkenntnisse stecken direkt drin, damit andere nicht in dieselben Fallen laufen:

- **CPU ohne AVX2 → Ableton Live 12 läuft NICHT.** Auf einem Intel Pentium **N4200**
  (Apollo Lake / Goldmont, kein AVX/AVX2) bricht der Live-12-Installer mit CPU-Fehler ab.
  Lösung: **Ableton Live 11.3.35 Lite** (letzte 11er-Version, kein AVX2-Zwang).
  → Auf solchen CPUs immer AVX2-freie Software wählen (Live ≤ 11, Cakewalk, REAPER).
- **Lite ist gratis, aber braucht einen Lizenzcode** aus einem Hardware-Bundle
  (z. B. Numark Party Mix oder ein MIDI-Keyboard) – kein freier Download ohne Code.
- **Schwache CPU = ASIO4ALL + große Buffer.** Standard-Windows-Audiotreiber sind zu
  latenzschwach; ASIO4ALL mit 44,1 kHz und Buffer 512–1024 läuft stabil.
- **AbletonMCP funktioniert auch in Lite** (es nutzt kein Max for Live), aber es gibt
  **kein Echtzeit-Jammen Note-für-Note** – Claude reagiert nicht beat-genau auf dein Spiel.

---

## Hardware, um die es hier geht

| Gerät | Typ | Rolle | Ableton-Einbindung |
|-------|-----|-------|--------------------|
| **Akai APC Key 25 mk2** | USB-MIDI-Keyboard | Melodie / Akkorde | natives Control-Surface-Skript (fast Plug & Play) |
| **Numark Party Mix** | USB-DJ-Controller | Steuerung / Trigger | manuelles MIDI-Mapping (kein Hersteller-Skript) |
| **NUX DP-2000** | digitales Percussion-Pad (8 Pads) | Drums live spielen | als MIDI-Drum-Eingang |

---

## Aufbau des Repos

```
ableton-lite-mcp-laptop/
├── README.md                         ← diese Übersicht
├── remote-script/
│   └── __init__.py                   ← AbletonMCP Remote-Script (in Ableton kopieren)
├── midi-clips/                        ← 4 fertige Clips (C-Dur, 90 BPM) + PowerShell-Generatoren
│   ├── Drums_Backbeat_90bpm.mid
│   ├── Bassline_C-Dur.mid
│   ├── Akkorde_C-Dur_C-G-Am-F.mid
│   ├── Melodie_Lead_C-Dur.mid
│   ├── generate-*.ps1                ← erzeugen die .mid-Dateien aus rohen Bytes (kein Python nötig)
│   └── LIESMICH.txt                  ← Tonart/Aufbau
├── device-setup/
│   ├── Numark-PartyMix-Setup.md      ← Party Mix in Ableton einbinden (MIDI-Mapping)
│   └── NUX-DP2000-Setup.md           ← DP-2000 als Drum-Eingang nutzen
├── guides/
│   ├── Ableton-Live-Lite-Einrichtung.md   ← Schritt-für-Schritt: Lizenz → Audio → MIDI → Clips
│   ├── AbletonMCP-Anbindung.md            ← MCP-Server + Remote-Script + Claude verbinden
│   ├── 1-Lite-vorbereiten.ps1             ← öffnet ableton.com (Login/Redeem/Download)
│   ├── 1-Remote-Script-installieren.ps1   ← kopiert das Remote-Script in den richtigen Live-Ordner
│   ├── SCHNELLSTART.txt
│   └── START-HIER.txt
└── config/
    └── claude_desktop_config.json     ← fertiger MCP-Block für Claude Desktop
```

---

## Schnellstart

1. **Ableton Live Lite installieren & autorisieren** → `guides/Ableton-Live-Lite-Einrichtung.md`
   (auf Nicht-AVX2-CPUs **Live 11.3.35 Lite** statt Live 12).
2. **Audio einrichten** (ASIO4ALL, 44,1 kHz, Buffer 512–1024) → selber Guide, Schritt 4.
   *(ASIO4ALL ist hier bewusst nicht enthalten – siehe Hinweis unten.)*
3. **MIDI-Geräte aktivieren** → Prefs → „Link, Tempo & MIDI" → MIDI Ports → Track = On.
   Geräte-Details: `device-setup/`.
4. **MIDI-Clips importieren** → `.mid` aus `midi-clips/` auf MIDI-Spuren ziehen, Tempo 90 BPM.
5. **(Optional) Claude anbinden** → `guides/AbletonMCP-Anbindung.md`.

---

## Claude ↔ Ableton (AbletonMCP)

```
   Claude (Code oder Desktop)
        │  MCP
   MCP-Server  "ableton-mcp"   (Python, via uv/uvx)
        │  TCP-Socket  localhost:9877
   Remote-Script "AbletonMCP"  ──►  läuft IN Ableton Live
```

Sobald die Verbindung steht, kann Claude u. a.: Session-/Spur-Infos lesen, MIDI-Spuren
anlegen & benennen, Instrumente/Drum-Kits/Effekte aus dem Browser laden, Clips mit Noten
erzeugen, Clips abfeuern/stoppen, Tempo setzen.

> **Windows-Stolperfalle (verifiziert):** Bei Live 11 wird das Remote-Script im
> `User Remote Scripts`-Ordner unter `%APPDATA%` **nicht** zuverlässig im Control-Surface-Dropdown
> erkannt. Was funktioniert: das Skript zusätzlich nach
> `C:\ProgramData\Ableton\Live 11 Lite\Resources\MIDI Remote Scripts\AbletonMCP\__init__.py`
> legen (dorthin, wo auch die mitgelieferten Skripte liegen), dann Ableton neu starten.
>
> **TLS-Stolperfalle:** Hinter Virenscanner/Proxy mit SSL-Interception scheitern die
> PyPI/GitHub-Downloads von `uv`; mit `--native-tls` bzw. `--system-certs` arbeiten.

---

## Hinweis zu ASIO4ALL

Der ASIO4ALL-Installer ist **absichtlich nicht** in diesem Repo enthalten (Fremdsoftware,
eigene Lizenz). Lade ihn bei Bedarf direkt von der offiziellen Seite: <https://asio4all.org/>.

---

## Credits & Lizenz

- Das Remote-Script unter `remote-script/__init__.py` stammt aus dem Open-Source-Projekt
  **AbletonMCP** von Siddharth Ahuja: <https://github.com/ahujasid/ableton-mcp> (MIT-Lizenz).
- Die Anleitungen, MIDI-Clips und Hilfsskripte in diesem Repo sind frei verwendbar.

Ableton, Ableton Live und Max for Live sind Marken der Ableton AG. Akai, Numark und NUX
sind Marken der jeweiligen Hersteller. Dieses Repo steht in keiner Verbindung zu diesen Firmen.
