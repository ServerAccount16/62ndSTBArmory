# Run from the repository root. Monochrome masks take their color from VISR.
param([switch]$ResponsesOnly,[switch]$SignalsOnly)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$src = New-Item -ItemType Directory -Force .hemttout/order-icons
$out = New-Item -ItemType Directory -Force addons/62stb_visr_command/ui
$paths = [ordered]@{
    enemyinfantry = @(
        @(10,64,64,10,118,64,64,118,10,64),
        @(38,38,90,90),@(90,38,38,90))
    enemyvehicle = @(
        @(15,69,113,69,100,95,28,95,15,69),
        @(30,69,42,42,75,42,89,69),@(76,44,116,26))
    enemyaircraft = @(,@(64,8,73,24,74,48,116,72,116,84,74,72,73,94,88,107,88,116,64,109,40,116,40,107,55,94,54,72,12,84,12,72,54,48,55,24,64,8))
    suspectedexplosives = @(
        @(12,92,28,65,100,65,116,92,116,103,12,103,12,92),
        @(64,18,64,48),@(23,32,41,50),@(105,32,87,50))
    landingzone = @(@(44,35,44,93),@(84,35,84,93),@(44,64,84,64))
    casualtycollectionpoint = @(
        @(12,45,12,14,43,14),@(85,14,116,14,116,45),
        @(12,83,12,114,43,114),@(85,114,116,114,116,83),
        @(64,31,64,97),@(31,64,97,64))
    resupplyrequested = @(
        @(20,57,108,57,108,112,20,112,20,57),
        @(20,57,64,13,108,57),@(64,13,64,57),@(20,74,108,74),@(64,74,64,112))
    extractionrequested = @(
        @(12,78,12,109,116,109,116,78),@(64,88,64,13),@(31,46,64,13,97,46))
    ceasemovement = @(
        @(44,14,84,14,114,44,114,84,84,114,44,114,14,84,14,44,44,14),
        @(33,64,95,64))
    readytobreach = @(
        @(21,109,21,15,106,15,106,109),@(36,66,57,87,92,46))
    reply_pending = @()
    reply_unknown = @(,@(24,64,104,64))
    reply_ack = @(,@(12,62,49,97,115,27))
    reply_pos = @(,@(64,9,119,64,64,119,9,64,64,9))
    reply_wait = @(@(20,56,20,72),@(64,56,64,72),@(108,56,108,72))
    reply_done = @(@(6,62,32,93,83,29),@(55,80,68,93,120,29))
    reply_unable = @(@(64,12,64,78),@(64,98,64,115))
    reply_lost = @(@(20,20,108,108),@(20,108,108,20))
    move = @(
        @(18,64,64,14,110,64,64,114,18,64),
        @(44,71,64,50,84,71))
    observe = @(
        @(10,64,31,43,47,34,64,31,81,34,97,43,118,64,97,85,81,94,64,97,47,94,31,85,10,64),
        @(64,10,64,21), @(64,107,64,118))
    breach = @(
        @(42,41,42,16,101,16,101,112,42,112,42,87),
        @(10,64,75,64), @(56,44,76,64,56,84))
    hold = @(
        @(20,20,108,20,108,108,20,108,20,20),
        @(51,42,51,86), @(77,42,77,86))
    suppress = @(
        @(64,8,64,45), @(64,83,64,120), @(8,64,45,64), @(83,64,120,64))
    stackup = @(
        @(23,52,64,23,105,52), @(23,78,64,49,105,78), @(23,104,64,75,105,104))
    fallback = @(
        @(65,21,21,64,65,107), @(106,21,62,64,106,107))
    regroup = @(
        @(12,12,36,36), @(12,36,36,36,36,12),
        @(116,12,92,36), @(92,12,92,36,116,36),
        @(12,116,36,92), @(12,92,36,92,36,116),
        @(116,116,92,92), @(92,116,92,92,116,92))
    enemycontact = @(
        @(64,14,116,105,12,105,64,14), @(45,85,64,54,83,85))
    danger = @(
        @(64,14,116,105,12,105,64,14), @(64,46,64,77), @(64,84,64,93))
    areaclear = @(,@(36,63,57,84,94,44))
    needassistance = @(
        @(48,47,48,23,80,23,80,47), @(48,81,48,105,80,105,80,81),
        @(23,48,47,48), @(23,80,47,80), @(81,48,105,48), @(81,80,105,80))
    needcorpsman = @(,@(48,16,80,16,80,48,112,48,112,80,80,80,80,112,48,112,48,80,16,80,16,48,48,48,48,16))
    edge = @(@(20,88,64,34,108,88), @(46,93,64,71,82,93))
    roe = @(
        @(64,12,106,28,106,59,101,79,86,99,64,115,42,99,27,79,22,59,22,28,64,12),
        @(43,60,59,76,87,45))
    countdown = @(
        @(49,11,79,11), @(64,11,64,27), @(98,38,109,27), @(64,41,64,70,84,82))
    abort = @(
        @(44,15,84,15,113,44,113,84,84,113,44,113,15,84,15,44,44,15),
        @(44,44,84,84), @(44,84,84,44))
}
foreach ($name in $paths.Keys) {
    if ($SignalsOnly -and $name -notin 'enemyinfantry','enemyvehicle','enemyaircraft','suspectedexplosives','landingzone','casualtycollectionpoint','resupplyrequested','extractionrequested','ceasemovement','readytobreach') {continue}
    if ($ResponsesOnly -and $name -notlike 'reply_*') {continue}
    $bitmap = [Drawing.Bitmap]::new(128,128)
    $g = [Drawing.Graphics]::FromImage($bitmap)
    $g.SmoothingMode = 'AntiAlias'
    foreach ($width in 13,7) {
        $ink = if ($width -eq 13) {[Drawing.Color]::FromArgb(190,0,0,0)} else {[Drawing.Color]::White}
        $stroke = if ($name -like 'reply_*') {$width + 6} else {$width}
        $pen = [Drawing.Pen]::new($ink,$stroke)
        $pen.LineJoin = 'Round'
        foreach ($line in $paths[$name]) {
            [Drawing.Point[]]$points = for ($i=0; $i -lt $line.Count; $i+=2) {
                [Drawing.Point]::new($line[$i],$line[$i+1])
            }
            $g.DrawLines($pen,$points)
        }
        if ($name -eq 'reply_pending') { $g.DrawEllipse($pen,17,17,94,94) }
        if ($name -eq 'landingzone') { $g.DrawEllipse($pen,12,12,104,104) }
        if ($name -eq 'observe') { $g.DrawEllipse($pen,48,48,32,32) }
        if ($name -eq 'suppress') { $g.DrawEllipse($pen,28,28,72,72) }
        if ($name -eq 'regroup') { $g.DrawEllipse($pen,49,49,30,30) }
        if ($name -in 'areaclear','needassistance') { $g.DrawEllipse($pen,14,14,100,100) }
        if ($name -eq 'needassistance') { $g.DrawEllipse($pen,40,40,48,48) }
        if ($name -eq 'countdown') { $g.DrawEllipse($pen,20,26,88,88) }
        $pen.Dispose()
    }
    $g.Dispose()
    $png = Join-Path $src.FullName "$name.png"
    $bitmap.Save($png,[Drawing.Imaging.ImageFormat]::Png)
    $bitmap.Dispose()
    $paa = Join-Path $src.FullName "$name-$([guid]::NewGuid()).paa"
    hemtt utils paa convert $png $paa
    if ($LASTEXITCODE) { throw "Failed to convert $name" }
    Move-Item -LiteralPath $paa -Destination (Join-Path $out.FullName "$name.paa") -Force
}
