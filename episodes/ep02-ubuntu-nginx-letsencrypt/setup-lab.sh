#!/usr/bin/env bash
set -euo pipefail
podman exec lab-ubuntu-nginx bash -c "
  apt-get update -qq &&
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq nginx certbot python3-certbot-nginx curl openssl &&
  ln -sf /etc/nginx/sites-available/example.com /etc/nginx/sites-enabled/example.com &&
  rm -f /etc/nginx/sites-enabled/default &&
  nginx -t && nginx &&
  curl -sk https://pebble:15000/roots/0 -o /usr/local/share/ca-certificates/pebble-root.crt &&
  update-ca-certificates
"
echo "Episode 2 lab ready."
