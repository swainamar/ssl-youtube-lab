# SSL/TLS 47-Day Automation YouTube Series Lab (`ssl-youtube-lab`)

Complete 10-episode production repository for the **SSL/TLS Certificate Renewal Automation** YouTube series—built around CA/Browser Forum Ballot SC-081v3.

## Why This Series Matters (Ballot SC-081v3 Timeline)

| Effective Date | Max TLS Validity | Max Domain Validation (DCV) Reuse | Minimum Renewals / Year |
| :--- | :--- | :--- | :--- |
| March 15, 2026 (In force) | 200 days | 200 days | ~2x / year |
| March 15, 2027 | 100 days | 100 days | ~4x / year |
| March 15, 2029 | 47 days | 10 days | ~8x / year |

## Complete 10-Episode Index

| Ep | Folder | Stack | Recording Strategy |
| :--- | :--- | :--- | :--- |
| 01 | `episodes/ep01-47-day-deadline/` | Timeline + OpenSSL Audit | Real `openssl` CLI + HTML timeline graphic |
| 02 | `episodes/ep02-ubuntu-nginx-letsencrypt/` | Ubuntu 24.04 + Nginx + Let's Encrypt | 100% real Docker + Pebble ACME + VHS |
| 03 | `episodes/ep03-ubuntu-apache-letsencrypt/` | Ubuntu 24.04 + Apache + Let's Encrypt | 100% real Docker + Pebble ACME + VHS |
| 04 | `episodes/ep04-rhel9-selinux-letsencrypt/` | RHEL 9 / Rocky 9 + Nginx & Apache | 100% real Rocky 9 Docker + Pebble + VHS |
| 05 | `episodes/ep05-dns01-wildcard-acmesh/` | Linux + `acme.sh` DNS-01 Wildcard | 100% real Docker + `pebble-challtestsrv` |
| 06 | `episodes/ep06-windows-iis-winacme/` | Windows Server + IIS + `win-acme` | Windows Server Eval VM + Pebble + PowerShell |
| 07 | `episodes/ep07-godaddy-linux-automation/` | GoDaddy + Linux (Nginx/Apache) | Real CLI + Simulated GoDaddy UI mockup |
| 08 | `episodes/ep08-sectigo-eab-rhel-nginx/` | Sectigo (Comodo) ACME+EAB + RHEL | Real Pebble EAB mode + Simulated Sectigo UI |
| 09 | `episodes/ep09-commercial-ssl-windows-iis/` | Sectigo/GoDaddy PFX + Windows IIS | Real OpenSSL/PowerShell + Windows Eval VM |
| 10 | `episodes/ep10-boomi-ssl-automation/` | Boomi Enterprise Keystores & API | Real `keytool`/`curl` + Simulated Boomi UI |

## Quick Start

```bash
# 1. Start the shared local ACME lab (Pebble + DNS/HTTP challenge server + Linux nodes)
docker compose up -d

# 2. Render all 4 simulated UI / timeline HTML screens to 1920x1080 PNGs
python3 scripts/render_mockups.py

# 3. Record any episode's terminal clip with Charmbracelet VHS
vhs episodes/ep02-ubuntu-nginx-letsencrypt/record.tape

# 4. Stitch video clip + TTS voiceover audio into final 1080p MP4
python3 scripts/assemble_video.py --video ep02.mp4 --audio ep02-vo.wav --out ep02-final.mp4
```

## Privacy & Sanitization Policy

Every script, config, and simulated dashboard strictly uses RFC 2606 placeholder domains (`example.com`, `api.example.com`), generic contacts (`admin@example.com`), and dummy tokens (`YOUR_API_KEY`).
