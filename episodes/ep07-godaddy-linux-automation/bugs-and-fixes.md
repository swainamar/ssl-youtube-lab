# Episode 7: 3 Real-World Bugs & Fixes (GoDaddy + Linux)
1. **HTTP `403 ACCESS_DENIED` on DNS API:** Caused by using an OTE test key instead of Production, or account domain-count eligibility rules.
2. **Missing Intermediate Chain (`gd_bundle-g2-g1.crt`):** Concatenate `cat example.crt gd_bundle-g2-g1.crt > fullchain.pem` for Nginx.
3. **Private Key Mismatch:** Verify cert and key modulus match with `openssl x509 -noout -modulus -in example.crt | md5sum` vs `openssl rsa -noout -modulus -in example.key | md5sum`.
