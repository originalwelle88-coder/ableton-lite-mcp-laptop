# NUX DP-2000 in Ableton Live 12 einbinden

**Wichtig zur Einordnung:** Die NUX DP-2000 ist **kein Digitalpiano**, sondern ein
**digitales Percussion-Pad** — 8 anschlagdynamische Pads mit eigenen Drum-Samples
(u. a. aus dem NUX-DM-8-Kit), 6 Effekten, MIDI IN/OUT, USB und optional Bluetooth-MIDI.

Das ist ideal für dein Setup: Damit kannst du die **Drums live spielen**, statt sie nur
vom MIDI-Clip abspielen zu lassen. Es gibt zwei Betriebsarten:

1. **Als USB-MIDI-Controller** → die Pads spielen ein **Drum Rack / Instrument in Ableton**
   (du nutzt Abletons Sounds, nimmst MIDI auf, kannst alles editieren). ← meist die beste Wahl
2. **Als eigenständiges Klangmodul** → die DP-2000 erzeugt ihre **eigenen Sounds** und du
   nimmst ihr **Audio-Signal** in Ableton auf (über ein Audio-Interface).

> Wie deine anderen Geräte: Die DP-2000 muss am **Musik-PC** hängen (dort läuft Ableton).

---

## Variante 1 — Als USB-MIDI-Drumpad (empfohlen)

### Schritt 1: Anschließen & erkennen lassen
1. DP-2000 per **USB** an den Musik-PC stecken (NUX-USB-Geräte sind i. d. R. class-compliant,
   kein Treiber nötig). Alternativ ginge auch ein klassisches MIDI-Kabel via Interface.
2. Ableton → **Einstellungen** (`Strg + ,`) → **„Link, Tempo & MIDI"**.
3. Beim Eingang **„NUX DP-2000"** (o. ä.):
   - **Track** = **On**
   - **Remote** = **On** (nur falls du Pads auch zum Steuern/Mappen nutzen willst)

### Schritt 2: Drum Rack auf eine Spur laden
1. Neue **MIDI-Spur** anlegen.
2. Aus dem Ableton-Browser ein **Drum Rack** / Kit (z. B. „909", „Kit-Core", ein 808er)
   auf die Spur ziehen.
3. Spur **scharf schalten** (Arm, roter Punkt) → sie hört die DP-2000.
4. **Als „MIDI From"** die DP-2000 wählen (oder „All Ins").

### Schritt 3: Pad-Belegung herausfinden & zuordnen
Die 8 Pads senden bestimmte **MIDI-Notennummern** — diese stimmen **nicht zwangsläufig**
mit dem General-MIDI-Mapping (36 = Kick usw.) oder Abletons Drum-Rack-Pads überein.
So bringst du es zur Deckung:

- Spiele nacheinander jedes Pad. Im Drum Rack **leuchtet** der getroffene Pad auf →
  so siehst du, welche DP-2000-Taste welchen Ableton-Pad triggert.
- Stimmt die Zuordnung nicht (z. B. Kick liegt auf dem falschen Pad):
  - **Einfachste Lösung:** Im Drum Rack die einzelnen Pads/Samples so anordnen, dass sie
    zu deinen DP-2000-Pads passen (Pads im Rack lassen sich per Drag verschieben).
  - **Oder:** In der DP-2000 die Pad-MIDI-Noten im Menü anpassen (siehe NUX-Handbuch,
    Abschnitt MIDI/Note-Assign), bis sie zu deinem Kit passen.
- Tipp zum Auslesen: ein **MIDI-Monitor** (z. B. ein gratis Max-for-Live-„MIDI Monitor"
  oder ein Online-Tool) zeigt dir die genaue Notennummer pro Pad.

### Schritt 4: Live spielen / aufnehmen
- Du kannst jetzt **live zur Begleitung trommeln**.
- Zum Aufnehmen: Clip-Slot scharf schalten, Aufnahme starten, einspielen → fertiger
  Drum-Clip in deinem Stil. Damit kannst du den mitgelieferten `Drums_Backbeat_90bpm.mid`
  ersetzen oder ergänzen.

---

## Variante 2 — Als eigenständiges Klangmodul (DP-2000-Sounds nutzen)

Wenn du die **internen Sounds** der DP-2000 willst (die DM-8-Samples + ihre 6 Effekte):

1. **OUTPUT/PHONES** der DP-2000 mit einem **Audio-Interface-Eingang** am Musik-PC verbinden
   (die USB-Verbindung überträgt MIDI/Daten, aber für die internen Klänge brauchst du das
   **analoge Audiosignal**).
2. In Ableton eine **Audio-Spur** anlegen, als **„Audio From"** den Interface-Eingang wählen,
   **Monitor = In** und Spur **armen**.
3. Du hörst/nimmst jetzt die DP-2000-Sounds in Ableton auf (als Audio, nicht als MIDI).

> Hinweis: Als Audio kannst du die Drums später nicht mehr wie MIDI-Noten umschreiben,
> dafür bekommst du den Original-DP-2000-Klang inkl. ihrer Effekte.

Beide Varianten lassen sich kombinieren: Pads triggern Abletons Drum Rack **und** du nimmst
parallel das DP-2000-Audio auf — je nachdem, was besser klingt.

---

## Zusammenspiel mit deinem Set

Sinnvolle Rollenverteilung mit allen Geräten:

| Gerät | Rolle |
|-------|-------|
| **NUX DP-2000** (Pads) | **Drums live spielen** (statt/zusätzlich zum Drum-Clip) |
| **USB-Keyboard** | Melodie / Akkorde live |
| **Numark Party Mix** | Lautstärken/Crossfader mischen, Clips abfeuern |
| **Claude (AbletonMCP)** | erzeugt Clips/Akkorde, setzt Tempo, lädt Sounds |
| **MIDI-Clips** | Grundgerüst (Drums/Bass/Akkorde/Lead in C-Dur) |

Beispiel-Jam: Akkord-, Bass- und Lead-Clip laufen im Loop → du trommelst live auf der
DP-2000 dazu → mit dem Keyboard streust du eine Melodie ein → am Party Mix blendest du
die Lautstärken → Claude baut auf Zuruf eine neue Variation.

---

## Troubleshooting

| Problem | Lösung |
|--------|--------|
| DP-2000 nicht in den MIDI-Ports | USB neu einstecken, anderen Port, Ableton neu starten; ggf. MIDI-Kabel + Interface statt USB |
| Pads spielen keinen Ton in Ableton | Spur „Arm" an? „MIDI From" = DP-2000? Drum Rack geladen? |
| Pad triggert falschen Sound | Pads im Drum Rack umsortieren **oder** Pad-Note in der DP-2000 anpassen |
| Keine internen Sounds in Ableton | Variante 2: das ist Audio – Output der DP-2000 ins Interface, Audio-Spur nutzen |
| Latenz beim Spielen | Audio-Buffer in Ableton verkleinern (ASIO-Treiber des Interfaces nutzen) |

---

## Quellen
- NUX DP-2000 (Hersteller): https://nuxaudio.com/product/dp2000/
- Produktbeschreibung/Specs: https://www.americanmusical.com/p/nux-dp-2000-compact-digital-percussion-pad
