# Zero-dependency 1920x1080 PNG renderer using locally installed Google Chrome
$ErrorActionPreference = "Continue"
$Chrome = "C:\Program Files\Google\Chrome\Application\chrome.exe"
$Root = "D:\Gemini\ssl-youtube-lab"
$OutDir = Join-Path $Root "rendered_screens"
$ProfileDir = Join-Path $env:TEMP "chrome-headless-profile"
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null
New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null

$Pages = @(
    @{ Src = "episodes\ep01-47-day-deadline\47-day-deadline-timeline.html"; Dst = "ep01-slide01-timeline.png" },
    @{ Src = "episodes\ep01-47-day-deadline\slide02-renewal-math.html";      Dst = "ep01-slide02-renewal-math.png" },
    @{ Src = "episodes\ep01-47-day-deadline\slide03-acme-http-vs-dns.html";  Dst = "ep01-slide03-acme-http-vs-dns.png" },
    @{ Src = "episodes\ep01-47-day-deadline\slide04-series-roadmap.html";    Dst = "ep01-slide04-series-roadmap.png" },
    @{ Src = "episodes\ep07-godaddy-linux-automation\simulated-godaddy-ui.html"; Dst = "ep07-godaddy-ui.png" },
    @{ Src = "episodes\ep08-sectigo-eab-rhel-nginx\simulated-sectigo-ui.html";   Dst = "ep08-sectigo-ui.png" },
    @{ Src = "episodes\ep10-boomi-ssl-automation\simulated-boomi-ui.html";       Dst = "ep10-boomi-ui.png" }
)

foreach ($p in $Pages) {
    $srcPath = Join-Path $Root $p.Src
    $dstPath = Join-Path $OutDir $p.Dst
    $uri = ([System.Uri]$srcPath).AbsoluteUri
    & $Chrome --headless=new --no-sandbox --disable-gpu --user-data-dir="$ProfileDir" --window-size=1920,1080 --hide-scrollbars --screenshot="$dstPath" "$uri" 2>&1 | Out-Null
    if (Test-Path $dstPath) {
        $kb = [math]::Round((Get-Item $dstPath).Length / 1KB, 1)
        Write-Host "RENDERED: $($p.Dst) ($kb KB)"
    } else {
        Write-Warning "FAILED: $($p.Dst)"
    }
}
