$ErrorActionPreference = 'Stop'
$blender = 'E:\SteamLibrary\steamapps\common\Blender\blender.exe'
Push-Location $PSScriptRoot
try {
    function Invoke-TacpadStage($scene,$script) {
        & $blender --background --factory-startup --disable-autoexec --offline-mode $scene --python-exit-code 1 -P $script
        if ($LASTEXITCODE) { throw "Failed $script" }
    }
    Invoke-TacpadStage source.blend fix.py
    Invoke-TacpadStage ArmaRig-IK.blend build.py
    Invoke-TacpadStage Playback.blend preview.py
    Invoke-TacpadStage ArmaRig-IK.blend audit.py
    ffmpeg -loglevel error -y -framerate 30 -i frames/front_%03d.png -framerate 30 -i frames/wrist_%03d.png -filter_complex "[0:v]crop=640:640:160:0[a];[a][1:v]hstack=inputs=2,drawbox=x=639:y=0:w=2:h=ih:color=0x80c9cc@0.4:t=fill" -c:v libx264 -crf 15 -pix_fmt yuv420p -movflags +faststart Wrist-check.mp4
    if ($LASTEXITCODE) { throw "Video encoding failed" }
    ffmpeg -v error -y -ss 1.2 -i Wrist-check.mp4 -frames:v 1 -vf scale=1000:-2 Preview.png
    if ($LASTEXITCODE) { throw "Still extraction failed" }
} finally { Pop-Location }
