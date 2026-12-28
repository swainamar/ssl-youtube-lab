# Assemble Episode 1 (4 rendered 1080p slides + ep01_voiceover.wav -> ep01-final.mp4)
param(
    [string]$AudioPath = "D:\Gemini\ssl-youtube-lab\episodes\ep01-47-day-deadline\ep01_voiceover.wav",
    [string]$OutMp4 = "D:\Gemini\ssl-youtube-lab\episodes\ep01-47-day-deadline\ep01-final.mp4"
)

$ErrorActionPreference = "Stop"
$Screens = "D:\Gemini\ssl-youtube-lab\rendered_screens"

if (-not (Test-Path $AudioPath)) {
    Write-Error "Place ep01_voiceover.wav at $AudioPath first."
    exit 1
}

# Measure exact audio duration via ffprobe and divide across 4 slides
$dur = [double](ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$AudioPath")
$seg = [math]::Round($dur / 4.0, 2)

$concatFile = Join-Path $env:TEMP "ep01_concat.txt"
@"
file '$Screens\ep01-slide01-timeline.png'
duration $seg
file '$Screens\ep01-slide02-renewal-math.png'
duration $seg
file '$Screens\ep01-slide03-acme-http-vs-dns.png'
duration $seg
file '$Screens\ep01-slide04-series-roadmap.png'
duration $seg
file '$Screens\ep01-slide04-series-roadmap.png'
"@ | Set-Content -Encoding Ascii $concatFile

ffmpeg -y -f concat -safe 0 -i "$concatFile" -i "$AudioPath" `
  -c:v libx264 -r 30 -pix_fmt yuv420p -crf 18 `
  -c:a aac -b:a 192k -shortest "$OutMp4"

Write-Host "DONE: Built Episode 1 YouTube video -> $OutMp4"
