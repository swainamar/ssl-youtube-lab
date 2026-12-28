# Episode 5: 3 Real-World Bugs & Fixes (DNS-01 Wildcard + acme.sh)
1. **DNS TXT Propagation Timeout:** Add `--dnssleep 60` (or use `--dns` polling) so the CA sees `_acme-challenge.example.com`.
2. **Cron Job Missing API Keys:** Verify `~/.acme.sh/account.conf` saved `SAVED_CF_Token` / provider variables.
3. **Root vs. Non-Root Cron Path:** Ensure `acme.sh --install-cronjob` runs under the same user that owns `/etc/nginx/ssl`.
