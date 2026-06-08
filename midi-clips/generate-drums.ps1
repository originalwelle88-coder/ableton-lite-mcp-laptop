# Erzeugt ein Drum-Pattern (Format-0 MIDI, Kanal 10 / GM-Drums). 90 BPM, 4 Takte.
# GM-Mapping:  36=Kick  38=Snare  42=Closed HiHat  46=Open HiHat  49=Crash
$ppq   = 480
$tempo = 0x0A2C2B   # 90 BPM
$ch    = 9          # Kanal 10 (0-basiert = 9) -> Status 0x99 / 0x89

function ConvertTo-VLQ([int]$n) {
    $out = New-Object System.Collections.Generic.List[byte]
    $out.Add([byte]($n -band 0x7F)); $n = $n -shr 7
    while ($n -gt 0) { $out.Insert(0, [byte](($n -band 0x7F) -bor 0x80)); $n = $n -shr 7 }
    return ,$out.ToArray()
}

function Write-Midi($notes, $path, $channel) {
    $on  = [byte](0x90 -bor $channel)
    $off = [byte](0x80 -bor $channel)
    $events = New-Object System.Collections.Generic.List[object]
    foreach ($n in $notes) {
        $events.Add([pscustomobject]@{ time=$n.t;        pri=1; bytes=@($on,  [byte]$n.p, [byte]$n.v) })
        $events.Add([pscustomobject]@{ time=($n.t+$n.d); pri=0; bytes=@($off, [byte]$n.p, [byte]0x40) })
    }
    $sorted = $events | Sort-Object time, pri
    $track = New-Object System.Collections.Generic.List[byte]
    $track.AddRange([byte[]]@(0x00,0xFF,0x51,0x03, (($tempo -shr 16)-band 0xFF), (($tempo -shr 8)-band 0xFF), ($tempo -band 0xFF)))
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

$bar = 1920; $q = 480; $e = 240; $hit = 60
$notes = New-Object System.Collections.Generic.List[object]

for ($b = 0; $b -lt 4; $b++) {
    $o = $b * $bar
    # Kick auf Zaehlzeit 1 und 3
    $notes.Add(@{ t=$o;        d=$hit; p=36; v=112 })
    $notes.Add(@{ t=$o+2*$q;   d=$hit; p=36; v=108 })
    # Snare (Backbeat) auf 2 und 4
    $notes.Add(@{ t=$o+1*$q;   d=$hit; p=38; v=106 })
    $notes.Add(@{ t=$o+3*$q;   d=$hit; p=38; v=106 })
    # Closed HiHat auf jeder Achtel; letzte Achtel im letzten Takt = Open HiHat (Fill ins Loop)
    for ($i = 0; $i -lt 8; $i++) {
        $t = $o + $i*$e
        $isLastEighthOfLoop = ($b -eq 3 -and $i -eq 7)
        if ($isLastEighthOfLoop) {
            $notes.Add(@{ t=$t; d=$e; p=46; v=92 })   # Open HiHat
        } else {
            $vel = if ($i % 2 -eq 0) { 96 } else { 74 }  # Downbeats etwas lauter
            $notes.Add(@{ t=$t; d=$hit; p=42; v=$vel })
        }
    }
}
# Crash auf den allerersten Schlag (Loop-Anfang)
$notes.Add(@{ t=0; d=$q; p=49; v=104 })

Write-Midi $notes (Join-Path $PSScriptRoot "Drums_Backbeat_90bpm.mid") $ch
Write-Host "Fertig."
