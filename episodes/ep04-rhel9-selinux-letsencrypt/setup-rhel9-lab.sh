#!/usr/bin/env bash
set -euo pipefail
docker exec lab-rocky-rhel9 bash -c "
  dnf install -y -q epel-release &&
  dnf install -y -q nginx certbot python3-certbot-nginx curl openssl &&
  curl -sk https://pebble:15000/roots/0 -o /etc/pki/ca-trust/source/anchors/pebble-root.crt &&
  update-ca-trust extract
"
echo "Episode 4 RHEL 9 / Rocky 9 lab ready."
