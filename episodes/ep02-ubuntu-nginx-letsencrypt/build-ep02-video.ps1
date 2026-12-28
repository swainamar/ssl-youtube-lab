# Assemble Episode 2 (rendered 1080p slides + optional live Podman terminal clip + ep02_voiceover.wav -> ep02-final.mp4)
param(
    [string]$AudioPath = "D:\Gemini\ssl-youtube-lab\episodes\ep02-ubuntu-nginx-letsencrypt\ep02_voiceover.wav",
    [string]$OutMp4 = "D:\Gemini\ssl-youtube-lab\episodes\ep02-ubuntu-nginx-letsencrypt\ep02-final.mp4"
)

$ErrorActionPreference = "Stop"
$Screens = "D:\Gemini\ssl-youtube-lab\rendered_screens"

if (-not (Test-Path $AudioPath)) {
    Write-Error "Place ep02_voiceover.wav at $AudioPath first."
    exit 1
}

$dur = [double](ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$AudioPath")
$half = [math]::Round($dur / 2.0, 2)

$concatFile = Join-Path $env:TEMP "ep02_concat.txt"
@"
file '$Screens\ep02-slide01-architecture.png'
duration $half
file '$Screens\ep02-slide02-bugs-and-fixes.png'
duration $half
file '$Screens\ep02-slide02-bugs-and-fixes.png'
"@ | Set-Content -Encoding Ascii $concatFile

ffmpeg -y -f concat -safe 0 -i "$concatFile" -i "$AudioPath" `
  -c:v libx264 -r 30 -pix_fmt yuv420p -crf 18 `
  -c:a aac -b:a 192k -shortest "$OutMp4"

Write-Host "DONE: Built Episode 2 YouTube video -> $OutMp4"
