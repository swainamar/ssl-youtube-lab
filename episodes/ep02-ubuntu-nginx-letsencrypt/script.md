# Episode 2: Let's Encrypt + Nginx on Ubuntu (Certbot Auto-Renewal)
- **Hook (0:00–0:20):** With 100-day and 47-day SSL limits, your Nginx server must renew and reload itself without human intervention.
- **Demo (0:20–6:30):** Run `setup-lab.sh`, issue cert via `certbot --nginx`, inspect `fullchain.pem`, verify `systemctl list-timers`, run `--dry-run`.
- **Bugs & Fixes (6:30–10:30):** Walk through UFW port 80 timeout, wildcard `server_name _` error, and missing Nginx reload deploy hook.
