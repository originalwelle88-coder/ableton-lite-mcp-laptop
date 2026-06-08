# Erzeugt zwei Standard-MIDI-Dateien (Format 0):
#   C-Dur Akkordfolge C-G-Am-F  und passende Bassline. 90 BPM, 4 Takte.
$ppq   = 480                 # ticks pro Viertel
$tempo = 0x0A2C2B            # 90 BPM (Mikrosek. pro Viertel = 666667)

function ConvertTo-VLQ([int]$n) {
    $out = New-Object System.Collections.Generic.List[byte]
    $out.Add([byte]($n -band 0x7F))
    $n = $n -shr 7
    while ($n -gt 0) { $out.Insert(0, [byte](($n -band 0x7F) -bor 0x80)); $n = $n -shr 7 }
    return ,$out.ToArray()
}

# notes: Array von @{ t=start; d=dauer; p=pitch; v=velocity }
function Write-Midi($notes, $path) {
    $events = New-Object System.Collections.Generic.List[object]
    foreach ($n in $notes) {
        $events.Add([pscustomobject]@{ time=$n.t;        pri=1; bytes=@([byte]0x90, [byte]$n.p, [byte]$n.v) })  # note on
        $events.Add([pscustomobject]@{ time=($n.t+$n.d); pri=0; bytes=@([byte]0x80, [byte]$n.p, [byte]0x40) })  # note off
    }
    $sorted = $events | Sort-Object time, pri

    $track = New-Object System.Collections.Generic.List[byte]
    # Tempo-Meta am Anfang
    $track.AddRange([byte[]]@(0x00, 0xFF, 0x51, 0x03, (($tempo -shr 16) -band 0xFF), (($tempo -shr 8) -band 0xFF), ($tempo -band 0xFF)))

    $last = 0
    foreach ($e in $sorted) {
        $delta = [int]($e.time - $last); $last = $e.time
        $track.AddRange([byte[]](ConvertTo-VLQ $delta))
        $track.AddRange([byte[]]$e.bytes)
    }
    $track.AddRange([byte[]]@(0x00, 0xFF, 0x2F, 0x00))  # End of Track

    $len = $track.Count
    $file = New-Object System.Collections.Generic.List[byte]
    $file.AddRange([byte[]]@(0x4D,0x54,0x68,0x64, 0,0,0,6, 0,0, 0,1, (($ppq -shr 8) -band 0xFF), ($ppq -band 0xFF)))  # MThd
    $file.AddRange([byte[]]@(0x4D,0x54,0x72,0x6B, (($len -shr 24) -band 0xFF), (($len -shr 16) -band 0xFF), (($len -shr 8) -band 0xFF), ($len -band 0xFF)))  # MTrk
    $file.AddRange($track)

    [System.IO.File]::WriteAllBytes($path, $file.ToArray())
    Write-Host ("Geschrieben: {0} ({1} Bytes)" -f $path, $file.Count)
}

$bar = $ppq * 4   # 1 Takt = 1920 ticks

# --- Akkorde: C-G-Am-F, je Takt eine ganze Note (Velocity 80) ---
$chords = @(
    @{t=0*$bar; chord=@(60,64,67)},   # C  : C4 E4 G4
    @{t=1*$bar; chord=@(55,59,62)},   # G  : G3 B3 D4
    @{t=2*$bar; chord=@(57,60,64)},   # Am : A3 C4 E4
    @{t=3*$bar; chord=@(53,57,60)}    # F  : F3 A3 C4
)
$chordNotes = foreach ($c in $chords) { foreach ($p in $c.chord) { @{ t=$c.t; d=$bar; p=$p; v=80 } } }

# --- Bassline: Grundton (Halbe) + Quinte (Halbe) pro Takt (Velocity 92) ---
$half = $ppq * 2
$bassNotes = @(
    @{t=0*$bar;        d=$half; p=36; v=92}, @{t=0*$bar+$half; d=$half; p=43; v=92},  # C2 -> G2
    @{t=1*$bar;        d=$half; p=43; v=92}, @{t=1*$bar+$half; d=$half; p=50; v=92},  # G2 -> D3
    @{t=2*$bar;        d=$half; p=45; v=92}, @{t=2*$bar+$half; d=$half; p=52; v=92},  # A2 -> E3
    @{t=3*$bar;        d=$half; p=41; v=92}, @{t=3*$bar+$half; d=$half; p=48; v=92}   # F2 -> C3
)

$dir = $PSScriptRoot
Write-Midi $chordNotes (Join-Path $dir "Akkorde_C-Dur_C-G-Am-F.mid")
Write-Midi $bassNotes  (Join-Path $dir "Bassline_C-Dur.mid")
Write-Host "Fertig."
