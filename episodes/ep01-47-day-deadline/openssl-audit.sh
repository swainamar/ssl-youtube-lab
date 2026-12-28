#!/usr/bin/env bash
set -euo pipefail
# Quick TLS expiry audit command for Episode 1 terminal recording
DOMAIN="${1:-example.com}"
echo | openssl s_client -servername "${DOMAIN}" -connect "${DOMAIN}:443" 2>/dev/null   | openssl x509 -noout -subject -issuer -dates
