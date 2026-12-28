#!/usr/bin/env bash
set -euo pipefail
# Episode 8: Sectigo (formerly Comodo) ACME + External Account Binding (EAB)
# Test locally by mounting pebble/pebble-config-eab.json into lab-pebble!

ACME_SERVER="https://pebble:14000/dir" # Replace with Sectigo ACME URL in production
EAB_KID="sectigo-demo-kid-01"
EAB_HMAC="c2VjdGlnby1kZW1vLWh1bWFjLWtleS1mb3IteW91dHViZS1sYWI="

echo "Running Certbot with EAB credentials:"
echo "certbot certonly --nginx --server ${ACME_SERVER} --eab-kid ${EAB_KID} --eab-hmac-key ${EAB_HMAC} -d example.com --agree-tos -m admin@example.com --non-interactive"
