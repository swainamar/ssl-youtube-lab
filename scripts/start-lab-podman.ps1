# Native Podman lab launcher using --network host (avoids WSL2 /dev/net/tun pasta error)
$ErrorActionPreference = "Continue"
$Root = "D:\Gemini\ssl-youtube-lab"

# Clean up any previously created containers
foreach ($c in @("lab-pebble", "lab-challtestsrv", "lab-ubuntu-nginx", "lab-ubuntu-apache", "lab-rocky-rhel9")) {
    podman rm -f $c 2>$null | Out-Null
}

Write-Host "[1/5] Starting lab-challtestsrv (127.0.0.1:8053 DNS / 8055 HTTP)..."
podman run -d --name lab-challtestsrv --network host `
  ghcr.io/letsencrypt/pebble-challtestsrv:latest

Write-Host "[2/5] Starting lab-pebble ACME server (port 14000/15000)..."
podman run -d --name lab-pebble --network host `
  -e PEBBLE_VA_NOSLEEP=1 -e PEBBLE_WFE_NONCEREJECT=0 -e PEBBLE_VA_ALWAYS_VALID=1 `
  -v "${Root}\pebble\pebble-config.json:/test/config/pebble-config.json:ro" `
  ghcr.io/letsencrypt/pebble:latest `
  -config /test/config/pebble-config.json -dnsserver 127.0.0.1:8053

Write-Host "[3/5] Starting lab-ubuntu-nginx (Ubuntu 24.04)..."
podman run -d --name lab-ubuntu-nginx --network host `
  -v "${Root}\episodes\ep02-ubuntu-nginx-letsencrypt\nginx-example.conf:/etc/nginx/sites-available/example.com" `
  docker.io/library/ubuntu:24.04 sleep infinity

Write-Host "[4/5] Starting lab-ubuntu-apache (Ubuntu 24.04)..."
podman run -d --name lab-ubuntu-apache --network host `
  -v "${Root}\episodes\ep03-ubuntu-apache-letsencrypt\apache-example.conf:/etc/apache2/sites-available/example.com.conf" `
  docker.io/library/ubuntu:24.04 sleep infinity

Write-Host "[5/5] Starting lab-rocky-rhel9 (Rocky Linux 9)..."
podman run -d --name lab-rocky-rhel9 --network host `
  docker.io/library/rockylinux:9 sleep infinity

Write-Host "`nLab containers running:"
podman ps --format "table {{.Names}}`t{{.Status}}`t{{.Image}}"
