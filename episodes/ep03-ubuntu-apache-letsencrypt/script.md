# Episode 3: Let's Encrypt + Apache on Ubuntu (Certbot & VirtualHosts)
- **Hook (0:00–0:20):** Apache VirtualHost mismatches break more SSL renewals than anything else—here is how to automate cleanly.
- **Demo (0:20–6:30):** Enable `mod_ssl`, run `certbot --apache`, inspect generated `*-le-ssl.conf`, and verify `--dry-run`.
- **Bugs & Fixes (6:30–10:30):** `mod_ssl` off, duplicate `:443` vhosts via `apache2ctl -S`, and `cert.pem` vs `fullchain.pem`.
