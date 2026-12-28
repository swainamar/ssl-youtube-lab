#!/usr/bin/env bash
set -euo pipefail
# Episode 7: Automated SSL with GoDaddy DNS API + acme.sh (Placeholder Credentials)
export GD_Key="YOUR_GODADDY_PROD_API_KEY"
export GD_Secret="YOUR_GODADDY_PROD_API_SECRET"

echo "1. Issue automated cert using GoDaddy DNS-01:"
echo "   acme.sh --issue --dns dns_gd -d example.com -d www.example.com --dnssleep 60"
echo "2. Generate OpenSSL CSR for paid GoDaddy commercial SSL renewal:"
echo "   openssl req -new -newkey rsa:2048 -nodes -keyout example.com.key -out example.com.csr -subj '/CN=example.com'"
