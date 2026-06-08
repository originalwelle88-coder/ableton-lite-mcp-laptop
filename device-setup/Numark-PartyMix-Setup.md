# Numark Party Mix in Ableton Live 12 einbinden

Der **Numark Party Mix** ist ein class-compliant USB-MIDI-DJ-Controller (gedacht für
Serato DJ Lite). In Ableton gibt es **kein** fertiges Skript dafür — das ist aber kein
Problem: Wir binden ihn über **manuelles MIDI-Mapping** ein. Damit kannst du Fader,
Knöpfe und Pads **frei** auf alles in Ableton legen (Lautstärken, Clips, Effekte …).

> Wie Keyboard & Co.: Das Gerät muss am **Musik-PC** hängen (dort, wo Ableton läuft).

---

## Was der Party Mix hat (und wofür es sich in Ableton eignet)

| Bedienelement (pro Deck, 2x) | Sinnvolle Ableton-Funktion |
|------------------------------|----------------------------|
| **Volume-Fader**             | Track- oder Gruppen-Lautstärke |
| **EQ High / Low** (Knöpfe)   | EQ/Filter eines Tracks, oder Send-Regler |
| **Gain** (Knopf)             | Lautstärke-Trim oder ein Geräte-Parameter |
| **Pitch-Fader**              | Tempo-Nudge oder ein Effekt-Parameter |
| **Play / Cue / Sync** (Tasten)| Transport (Play/Stop) oder Szenen starten |
| **4 Performance-Pads**       | Clips starten **oder** Drums/Sounds spielen |
| **Jogwheel**                 | Effekt-Sweep (eingeschränkt, s. u.) |
| **Crossfader** (mittig)      | Ableton-Crossfader A/B (Überblenden) |

---

## Schritt 1 – Anschließen & von Ableton erkennen lassen

1. Party Mix per USB an den Musik-PC stecken (kein Treiber nötig, Windows erkennt ihn).
2. Ableton Live 12 → **Einstellungen** (`Strg + ,`) → **„Link, Tempo & MIDI"**.
3. Im Bereich **MIDI Ports** beim Eingang **„Numark Party Mix"** (o. ä. Name):
   - **Track** = **On**  (überträgt Noten/Steuerdaten)
   - **Remote** = **On**  (erlaubt MIDI-Mapping auf Bedienelemente)
   - (Sync optional aus)
4. Einstellungen schließen.

---

## Schritt 2 – Elemente per MIDI-Mapping verknüpfen

Das ist der Kern. So legst du **jeden** Regler/Knopf frei auf eine Funktion:

1. Oben rechts in Ableton den **„MIDI"**-Button anklicken (oder `Strg + M`).
   → Die mappbaren Stellen werden blau hervorgehoben.
2. In Ableton das Ziel anklicken (z. B. den **Lautstärke-Fader der Drum-Spur**).
3. Am Party Mix das Bedienelement bewegen/drücken (z. B. **Deck-A-Volume-Fader**).
   → Ableton zeigt die Zuordnung an (z. B. „CC 1").
4. Für weitere Elemente wiederholen.
5. `Strg + M` erneut drücken → Mapping-Modus verlassen, fertig.

> Tipp: Zugewiesene Mappings siehst du links in der **MIDI-Mappings-Liste**
> (im Mapping-Modus). Einträge dort lassen sich löschen/ändern.

---

## Schritt 3 – Empfohlenes Mapping für DEIN Set

Passend zu deinem Arrangement (Drums + Bass + Akkorde + Lead + Keyboard-Spur):

**Lautstärken / Mix**
- Deck-A-Volume-Fader  →  Lautstärke **Drums** (oder einer Drum+Bass-Gruppe)
- Deck-B-Volume-Fader  →  Lautstärke **Akkorde+Lead** (oder einzeln)
- Crossfader            →  Ableton-**Crossfader**: Drums/Bass der Seite **A**,
  Akkorde/Lead der Seite **B** zuweisen → sanft überblenden

**Performance-Pads (das Highlight)**
- Pads im **Cue-/Sampler-Modus** senden Noten → ideal zum **Clips starten**:
  - Pad 1 → Drum-Clip,  Pad 2 → Bass-Clip,  Pad 3 → Akkord-Clip,  Pad 4 → Lead-Clip
  - Im Session-View: Mapping-Modus an → Clip-Launch-Button anklicken → Pad drücken
- Alternativ Pads auf ein **Drum Rack** legen und **live Drums spielen**
  (dann mappst du nicht, sondern wählst die Drum-Spur als aktiv und die Pads
  spielen die Noten direkt — Pad-Noten ggf. im Clip/Rack zurechtschieben)

**Klangformung**
- EQ High / Low  →  High/Low eines **EQ Eight** oder die **Filter**-Frequenz
- Gain           →  Send-Regler (z. B. Reverb/Delay-Anteil) oder Track-Volume-Trim

**Transport**
- Play-Taste  →  globale **Play/Stop**
- Sync-Taste  →  z. B. **Szene starten** (ganze Reihe gleichzeitig)

**Pitch-Fader**
- Auf das **Master-Tempo** mappen (im Mapping-Modus Tempofeld anklicken).
  Den Wertebereich (Min/Max) dann links in der Mapping-Liste eng stellen,
  z. B. 85–95 BPM, damit es nur leicht nudged.

---

## Jogwheels – ehrlicher Hinweis

Die Jogwheels sind für **Scratching in Serato** gebaut und senden relative MIDI-Daten.
Ohne dediziertes Skript verhalten sie sich in Ableton **sprunghaft**. Realistisch:
- Du kannst ein Jogwheel auf einen **Effekt-Parameter** (z. B. Filter-Sweep) mappen —
  das macht als „Performance-Gimmick" Spaß, ist aber nicht so präzise wie ein Knopf.
- Für saubere Steuerung lieber **Fader, Knöpfe und Pads** nutzen.

---

## Die eingebaute Lightshow

Der Party Mix hat eine **eigene Soundkarte + Lightshow**, die auf das Audio reagiert,
das er ausgibt. Zwei Möglichkeiten:

- **A) Nur als MIDI-Controller** (empfohlen für niedrige Latenz): Audio läuft über
  deine normale Soundkarte. Die Lightshow bleibt dann meist dunkel — egal, du steuerst.
- **B) Lightshow aktiv**: In Ableton **Einstellungen → Audio → Audio-Ausgabegerät**
  auf den **Party Mix** stellen. Dann reagieren die Lichter auf deinen Master-Sound.
  Nachteil: evtl. **höhere Latenz** (class-compliant statt ASIO) und du nutzt dann
  diese Soundkarte statt deiner üblichen.

> Du kannst nicht ohne Weiteres gleichzeitig die niedrige Latenz deiner Hauptsoundkarte
> **und** die Lightshow haben — entscheide nach Situation (Üben = A, Party = B).

---

## Zusammenspiel mit Keyboard + Claude

Eine mögliche Live-Aufteilung:
- **USB-Keyboard** → spielt Melodie/Akkorde live (eigene MIDI-Spur, Arm an)
- **Party Mix Pads** → starten/stoppen die Clips (Drums/Bass/Akkorde/Lead) & Drums
- **Party Mix Fader/Crossfader** → mischen die Lautstärken live
- **Claude (via AbletonMCP)** → erzeugt neue Clips/Akkorde, setzt Tempo, lädt Sounds

So hast du Hände an Keyboard **und** Controller, während Claude im Hintergrund Material
liefert. CPU-schonend, weil alles MIDI ist.

---

## Troubleshooting

| Problem | Lösung |
|--------|--------|
| Party Mix taucht nicht in MIDI-Ports auf | USB neu einstecken, anderen Port testen, Ableton neu starten |
| Bewegen/Drücken bewirkt nichts | „Remote" für den Port auf **On**? Im Mapping-Modus (`Strg+M`)? |
| Pad löst falschen Sound/Clip aus | Pad-Modus am Gerät umschalten; Mapping neu setzen |
| Latenz/Knacken bei Lightshow-Modus | In Audio-Settings Buffer Size erhöhen, oder zurück zu Variante A |
| Fader „springt" beim Anfassen | Normal bei absoluten Fadern – kurz auf Position fahren |

---

## Quellen
- Party Mix + Ableton (MIDI-Mapping-Tutorial): https://remotify.io/ableton-controllers/numark-party-mix-ableton/
- Numark Party Mix (Hersteller/Handbuch): https://www.numark.com/product/party-mix-ii
