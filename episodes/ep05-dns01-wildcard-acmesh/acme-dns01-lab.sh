#!/usr/bin/env bash
set -euo pipefail
# Example acme.sh DNS-01 wildcard issuance flow (uses RFC 2606 example.com)
# Replace dns_cf / credentials with your real DNS provider plugin in production.
export CF_Token="YOUR_DNS_API_TOKEN"
export CF_Account_ID="YOUR_ACCOUNT_ID"

echo "Dry-run command for wildcard DNS-01 issuance:"
echo "acme.sh --issue --dns dns_cf -d example.com -d '*.example.com' --dnssleep 60"
echo "acme.sh --install-cert -d example.com --fullchain-file /etc/nginx/ssl/fullchain.pem --key-file /etc/nginx/ssl/privkey.pem --reloadcmd 'systemctl reload nginx'"
