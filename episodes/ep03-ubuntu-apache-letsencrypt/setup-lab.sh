#!/usr/bin/env bash
set -euo pipefail
podman exec lab-ubuntu-apache bash -c "
  apt-get update -qq &&
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq apache2 certbot python3-certbot-apache curl openssl &&
  a2enmod ssl rewrite &&
  a2ensite example.com.conf &&
  a2dissite 000-default.conf &&
  apache2ctl configtest && apache2ctl start &&
  curl -sk https://pebble:15000/roots/0 -o /usr/local/share/ca-certificates/pebble-root.crt &&
  update-ca-certificates
"
echo "Episode 3 lab ready."
