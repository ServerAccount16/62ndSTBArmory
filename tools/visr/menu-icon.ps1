# Run from the project root. ACE tints the white silhouette at render time.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$root = New-Item -ItemType Directory -Force .hemttout/visr_masks
$image = [Drawing.Bitmap]::new(128,128)
$graphics = [Drawing.Graphics]::FromImage($image)
$graphics.SmoothingMode = 'AntiAlias'
$outline = [Drawing.Pen]::new([Drawing.Color]::FromArgb(225,0,0,0),5)
$outline.LineJoin = 'Round'
# Three-quarter ECH55D silhouette. Keep the brow, lens and chin separated at 16 px.
$shapes = @(
    # Rounded shell with a stepped brow and a recessed crown stripe.
    @(12,55,16,40,24,26,35,16,49,9,60,7,74,19,83,34,87,44,96,44,90,28,82,16,71,7,86,10,99,17,110,28,117,41,120,50,60,52,56,56,35,57,30,47,21,46),
    # Earpiece and rear armour.
    @(10,68,12,58,19,51,26,52,31,59,31,74,23,71,23,61,18,61,18,72),
    # Visor turns down sharply into the narrow lower faceplate.
    @(40,63,110,58,111,74,105,95,96,98,85,96,75,90,60,75,43,69),
    # Sloping jaw rail and projecting chin.
    @(7,74,32,84,36,78,47,76,52,99,45,96,43,86,38,89,40,98,18,89),
    @(54,83,76,98,89,104,105,103,102,115,94,121,80,119,58,108))
try {
    foreach ($shape in $shapes) {
        [Drawing.Point[]]$points = for ($i=0; $i -lt $shape.Count; $i+=2) {
            [Drawing.Point]::new($shape[$i],$shape[$i+1])
        }
        $graphics.DrawPolygon($outline,$points)
        $graphics.FillPolygon([Drawing.Brushes]::White,$points)
    }
    # Tint-neutral lens facets leave the front reflection bright in any HUD colour.
    $shade = [Drawing.SolidBrush]::new([Drawing.Color]::FromArgb(96,0,0,0))
    $graphics.FillPolygon($shade,[Drawing.Point[]]@(
        [Drawing.Point]::new(40,63),[Drawing.Point]::new(83,60),
        [Drawing.Point]::new(91,77),[Drawing.Point]::new(85,96),
        [Drawing.Point]::new(75,90),[Drawing.Point]::new(60,75),[Drawing.Point]::new(43,69)))
    $shade.Dispose()
    $png = Join-Path $root.FullName 'visrMenu.png'
    $image.Save($png,[Drawing.Imaging.ImageFormat]::Png)
    $paa = Join-Path $root.FullName "visrMenu-$([guid]::NewGuid()).paa"
    hemtt utils paa convert $png $paa
    if ($LASTEXITCODE) {throw 'Failed to convert VISR menu icon'}
    Move-Item -LiteralPath $paa -Destination addons/62stb_compat_tcp_visr/ui/visrMenu.paa -Force
} finally {
    $outline.Dispose()
    $graphics.Dispose()
    $image.Dispose()
}
