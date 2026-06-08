# Ableton Live 12 **Lite** – Komplett-Einrichtung (dieser Laptop)

Diese Anleitung richtet **Ableton Live 12 Lite** (die kostenlose, NICHT-Trial-Version)
auf diesem Laptop ein – inklusive aller Optionen, die wir besprochen haben:
Audio/MIDI-Konfig für die schwache CPU, ASIO4ALL, Numark Party Mix, NUX DP-2000,
die fertigen MIDI-Clips und (optional) die AbletonMCP-Anbindung an Claude.

---

## ⚠️ Wichtig vorab – ehrliche Lage

**1. Lite ist gratis, aber nicht frei herunterladbar.** Du brauchst einen
**Lite-Lizenzcode**, der deiner Hardware beilag. Sehr wahrscheinlich beim
**Numark Party Mix** oder deinem **USB-MIDI-Keyboard** (viele Controller bringen
„Ableton Live Lite" mit). Den Code kann ich **nicht** erzeugen oder beschaffen –
das musst du aus der Box / dem Beipackzettel / dem Hersteller-Portal holen.
Ohne diesen Code gibt es nur die 90-Tage-Trial (kann nicht speichern/exportieren).

**2. Dieser Laptop ist schwach.** Intel Pentium **N4200**, 4 Kerne @ 1,1 GHz,
11,8 GB RAM. Das liegt **unter** Abletons Empfehlung. Lite läuft, aber halte
Projekte klein (wenige Spuren, schlanke Instrumente) und nutze die Audio-Settings
aus **Schritt 4** – sonst knackst/ruckelt es. Genau dafür ist ASIO4ALL dabei.

**3. Lite-Grenzen** (für die Planung gut zu wissen):
- max. **8 Spuren** (Audio + MIDI zusammen) → unsere 4 Clips + 1 Keyboard-Spur = 5 ✔
- max. **8 Szenen**, **2 Send/Return**, 21 Audio-Effekte, 8 MIDI-Effekte, 4 Instrumente
- **kein Max for Live** (→ siehe AbletonMCP-Hinweis in Schritt 8)

---

## Schritt 1 – Lite-Lizenzcode finden

Suche an folgenden Stellen nach einem Code à la `XXXX-XXXX-XXXX-XXXX` + Hinweis
„Ableton Live Lite":
- **Numark Party Mix**: Karte/Flyer in der Box, oder im **Numark-/inMusic-Konto**
  nach Registrierung der Seriennummer. (Numark bündelt oft „Serato DJ Lite" UND
  manchmal „Ableton Live Lite" – prüfe beides.)
- **MIDI-Keyboard**: Beipackkarte „Software Download" / Bundle-Code des Herstellers.
- Hersteller-Portal: dort Seriennummer eingeben → Bundle-Codes werden angezeigt.

> Findest du **keinen** Lite-Code, hast du zwei legale Optionen:
> (a) 90-Tage-**Trial** zum Lernen/Mappen (kein Speichern), oder
> (b) eine kostenlose Alternativ-DAW (z. B. **Cakewalk**/**Reaper**) – frag mich,
>     dann stelle ich die Clips dafür bereit.

---

## Schritt 2 – Ableton-Konto + Code einlösen

1. Konto erstellen/anmelden: https://www.ableton.com/en/login/
2. Code einlösen: https://www.ableton.com/en/redeem/  → Lite-Code eingeben.
   Danach erscheint **Live 12 Lite** in deinem Konto unter „Lizenzen".
3. Downloads-Seite: https://www.ableton.com/en/download/  → **Live 12** (Windows,
   64-bit) herunterladen. (Es ist EIN großer Installer ~3 GB; die Edition „Lite"
   wird über deine Lizenz/Autorisierung bestimmt, nicht über einen eigenen Download.)

> Das eigentliche Herunterladen/Installieren passiert in deinem Browser bzw. per
> GUI-Installer – das kann ich nicht für dich klicken. Das Hilfsskript
> `1-Lite-vorbereiten.ps1` öffnet dir die richtigen Seiten und legt alles bereit.

---

## Schritt 3 – Installieren & autorisieren

1. Den heruntergeladenen Installer ausführen, den Anweisungen folgen.
2. Live starten → mit deinem **Ableton-Konto autorisieren** (online, einmalig).
   Es sollte oben „Live 12 Lite" stehen.

---

## Schritt 4 – Audio einrichten (WICHTIG bei dieser CPU)

Ohne dedizierte Soundkarte ist der Windows-Standardtreiber latenzschwach. Nutze
**ASIO4ALL** (liegt in `Tools\ASIO4ALL_2_20_1.exe` bereit):

1. `Tools\ASIO4ALL_2_20_1.exe` installieren (Doppelklick, Standard durchklicken).
2. In Ableton: **Strg + ,** → Reiter **„Audio"**.
3. **Driver Type** = `ASIO`, **Audio Device** = `ASIO4ALL v2`.
4. **Sample Rate** = `44100` Hz (nicht höher – spart CPU).
5. **Buffer Size** = mit `512` Samples starten; wenn es knackt → `1024`.
   (Größer = stabiler aber träger; für Lernen/Begleitung völlig ok.)
6. Über „Hardware Setup" in ASIO4ALL nur deine echte Ausgabe (Kopfhörer/Boxen)
   aktivieren, Rest deaktivieren.

> CPU schonen: Plug-ins sparsam, „Grand Piano" nur wenn nötig (schwer), lieber
> schlanke Synths; Reverb/Hall sparsam; nicht zu viele Spuren gleichzeitig.

---

## Schritt 5 – MIDI-Geräte aktivieren

**Strg + ,** → Reiter **„Link, Tempo & MIDI"** → unter **MIDI Ports**:
- Für **Keyboard**, **Numark Party Mix** und **NUX DP-2000** jeweils
  **Track** = **On** (damit Spuren das Gerät als Eingang hören).
- **Remote** = On nur dort, wo du per Knopf/Fader steuern willst (Party Mix).

Details pro Gerät:
- **Numark Party Mix** → `Numark-PartyMix-Setup.md` (manuelles MIDI-Mapping von
  Fadern/Pads/Crossfader, da kein Hersteller-Skript).
- **NUX DP-2000** → `NUX-DP2000-Setup.md` (8 Pads als Drum-Eingang nutzen).

---

## Schritt 6 – Fertige MIDI-Clips importieren

Im Ordner `MIDI-Clips\` liegen 4 Clips (C-Dur, 90 BPM):
`Drums_Backbeat_90bpm.mid`, `Bassline_C-Dur.mid`,
`Akkorde_C-Dur_C-G-Am-F.mid`, `Melodie_Lead_C-Dur.mid`.

So bringst du sie rein:
1. In Ableton **Session-** oder **Arrangement-View**.
2. Jede `.mid`-Datei per **Drag & Drop** aus dem Explorer auf eine **MIDI-Spur**
   ziehen (oder über den Browser → „Add Folder" diesen Ordner einbinden).
3. Auf jede Spur ein Instrument ziehen (Drum-Rack/Drums für Drums, Bass-Synth
   für Bass, Piano/Keys für Akkorde, Lead-Synth für Melodie).
4. Tempo auf **90 BPM** stellen.

(Siehe `MIDI-Clips\LIESMICH.txt` für Tonart/Aufbau.)

---

## Schritt 7 – Live mitspielen

1. Zweite/freie **MIDI-Spur** anlegen.
2. **MIDI From** = dein Keyboard (oder „All Ins"), Spur **armen** (roter Punkt).
3. Instrument drauf → zu den abgefeuerten Begleit-Clips live dazuspielen.
4. Drums live: dieselbe Methode mit dem **NUX DP-2000** auf einer Drum-Spur.

---

## Schritt 8 – (Optional) AbletonMCP / Claude-Anbindung

Damit Claude **auf diesem Laptop** in Ableton Spuren/Clips erzeugen kann, brauchst
du **Python + uv** (beides aktuell NICHT installiert) und das mitgelieferte
Remote-Script. Vollständige Anleitung im alten Paket-README; Kurzfassung:

1. **Python 3.8+** installieren (https://www.python.org/downloads/, „Add to PATH").
2. **uv** installieren:
   `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`
3. Remote-Script kopieren: `AbletonMCP_Remote_Script\__init__.py` →
   `%APPDATA%\Ableton\Live 12.x.x\Preferences\User Remote Scripts\AbletonMCP\__init__.py`
   (Ableton einmal gestartet haben, damit der Ordner existiert.)
4. In Ableton: Control Surface = **AbletonMCP**, In/Out = None.
5. Claude verbinden: `claude mcp add --transport stdio AbletonMCP uvx ableton-mcp`

> **Lite-Hinweis:** AbletonMCP nutzt KEIN Max for Live, funktioniert also auch in
> Lite – aber die 8-Spuren-Grenze gilt. **Kein** Echtzeit-Jammen Note-für-Note
> (Claude reagiert nicht beat-genau auf dein Spiel). Auf der N4200-CPU zusätzlich
> CPU-Last durch den MCP-Server – bei Knacksern erst Audio (Schritt 4) optimieren.

---

## Reihenfolge auf einen Blick

```
[1] Lite-Code finden (Numark/Keyboard-Box)         ← nur DU
[2] ableton.com: Konto → Code einlösen → Download   ← Browser (Skript öffnet Seiten)
[3] Installieren + mit Konto autorisieren           ← GUI
[4] ASIO4ALL installieren + Audio-Settings          ← Tools\ASIO4ALL_2_20_1.exe
[5] MIDI-Ports: Keyboard / Party Mix / DP-2000 an
[6] MIDI-Clips importieren (Drag & Drop)
[7] Live mitspielen
[8] (optional) Python+uv → AbletonMCP → Claude
```

Fragen oder hakt ein Schritt? Sag Bescheid – ich helfe gezielt weiter.
