#!/usr/bin/env bash
set -euo pipefail
# Episode 10: Boomi SSL Renewal Automation (Keystore + AtomSphere API)
BOOMI_ACCOUNT_ID="YOUR_BOOMI_ACCOUNT_ID"
BOOMI_API_USER="BOOMI_TOKEN.admin@example.com"
BOOMI_API_TOKEN="YOUR_BOOMI_API_TOKEN"
DOMAIN="api.example.com"
PFX_PASSWORD="ChangeMeStrongPass!"

echo "[1/3] Convert renewed PEM + fullchain into PKCS12 (.p12) for Boomi..."
openssl pkcs12 -export   -in "/etc/letsencrypt/live/${DOMAIN}/cert.pem"   -inkey "/etc/letsencrypt/live/${DOMAIN}/privkey.pem"   -certfile "/etc/letsencrypt/live/${DOMAIN}/chain.pem"   -out "${DOMAIN}.p12"   -name "${DOMAIN}"   -passout "pass:${PFX_PASSWORD}"

echo "[2/3] Verify full certificate chain inside PKCS12 keystore..."
keytool -list -v -keystore "${DOMAIN}.p12" -storetype PKCS12 -storepass "${PFX_PASSWORD}" | grep -E "Alias name|Owner|Issuer|Valid from"

echo "[3/3] Query existing Boomi Certificate components via AtomSphere API..."
curl -sS -u "${BOOMI_API_USER}:${BOOMI_API_TOKEN}"   -H "Accept: application/json"   -H "Content-Type: application/json"   -X POST "https://api.boomi.com/api/rest/v1/${BOOMI_ACCOUNT_ID}/ComponentMetadata/query"   -d '{"QueryFilter":{"expression":{"argument":["certificate"],"operator":"EQUALS","property":"type"}}}' | head -c 400
echo ""
