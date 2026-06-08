# Erzeugt eine Lead-Melodie (Format-0 MIDI) ueber C-G-Am-F in C-Dur. 90 BPM, 4 Takte.
$ppq   = 480
$tempo = 0x0A2C2B   # 90 BPM

function ConvertTo-VLQ([int]$n) {
    $out = New-Object System.Collections.Generic.List[byte]
    $out.Add([byte]($n -band 0x7F)); $n = $n -shr 7
    while ($n -gt 0) { $out.Insert(0, [byte](($n -band 0x7F) -bor 0x80)); $n = $n -shr 7 }
    return ,$out.ToArray()
}

function Write-Midi($notes, $path) {
    $events = New-Object System.Collections.Generic.List[object]
    foreach ($n in $notes) {
        $events.Add([pscustomobject]@{ time=$n.t;        pri=1; bytes=@([byte]0x90, [byte]$n.p, [byte]$n.v) })
        $events.Add([pscustomobject]@{ time=($n.t+$n.d); pri=0; bytes=@([byte]0x80, [byte]$n.p, [byte]0x40) })
    }
    $sorted = $events | Sort-Object time, pri
    $track = New-Object System.Collections.Generic.List[byte]
    $track.AddRange([byte[]]@(0x00,0xFF,0x51,0x03, (($tempo -shr 16) -band 0xFF), (($tempo -shr 8) -band 0xFF), ($tempo -band 0xFF)))
    $last = 0
    foreach ($e in $sorted) {
        $delta = [int]($e.time - $last); $last = $e.time
        $track.AddRange([byte[]](ConvertTo-VLQ $delta)); $track.AddRange([byte[]]$e.bytes)
    }
    $track.AddRange([byte[]]@(0x00,0xFF,0x2F,0x00))
    $len = $track.Count
    $file = New-Object System.Collections.Generic.List[byte]
    $file.AddRange([byte[]]@(0x4D,0x54,0x68,0x64,0,0,0,6,0,0,0,1,(($ppq -shr 8)-band 0xFF),($ppq -band 0xFF)))
    $file.AddRange([byte[]]@(0x4D,0x54,0x72,0x6B,(($len -shr 24)-band 0xFF),(($len -shr 16)-band 0xFF),(($len -shr 8)-band 0xFF),($len -band 0xFF)))
    $file.AddRange($track)
    [System.IO.File]::WriteAllBytes($path, $file.ToArray())
    Write-Host ("Geschrieben: {0} ({1} Bytes)" -f $path, $file.Count)
}

# Lead-Melodie: t=start (ticks), d=dauer, p=pitch, v=velocity
# Q=480 (Viertel), E=240 (Achtel), H=960 (Halbe)
$mel = @(
  # Takt 1  C (C E G) ----------------------------------
  @{t=0;    d=480; p=76; v=100}, # E5
  @{t=480;  d=240; p=79; v=92},  # G5
  @{t=720;  d=240; p=76; v=92},  # E5
  @{t=960;  d=480; p=72; v=95},  # C5
  @{t=1440; d=480; p=74; v=92},  # D5  (Durchgang -> G)
  # Takt 2  G (G B D) ----------------------------------
  @{t=1920; d=480; p=74; v=100}, # D5
  @{t=2400; d=240; p=71; v=92},  # B4
  @{t=2640; d=240; p=74; v=92},  # D5
  @{t=2880; d=480; p=79; v=95},  # G5
  @{t=3360; d=480; p=76; v=92},  # E5  (Durchgang)
  # Takt 3  Am (A C E) ---------------------------------
  @{t=3840; d=480; p=72; v=100}, # C5
  @{t=4320; d=240; p=76; v=92},  # E5
  @{t=4560; d=240; p=72; v=92},  # C5
  @{t=4800; d=480; p=69; v=95},  # A4  (Grundton Am)
  @{t=5280; d=480; p=71; v=92},  # B4  (Durchgang -> F)
  # Takt 4  F (F A C) ----------------------------------
  @{t=5760; d=480; p=72; v=100}, # C5
  @{t=6240; d=240; p=69; v=92},  # A4
  @{t=6480; d=240; p=65; v=92},  # F4  (Grundton F)
  @{t=6720; d=480; p=69; v=95},  # A4
  @{t=7200; d=480; p=72; v=98}   # C5  (Aufloesung -> zurueck zu C)
)

Write-Midi $mel (Join-Path $PSScriptRoot "Melodie_Lead_C-Dur.mid")
Write-Host "Fertig."
