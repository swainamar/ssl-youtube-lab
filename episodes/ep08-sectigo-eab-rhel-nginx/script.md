# Episode 8: Sectigo (formerly Comodo) ACME + EAB on RHEL & Nginx
- **Hook (0:00–0:20):** Enterprise teams using Sectigo OV/EV certificates don't have to renew manually—External Account Binding (EAB) unlocks full ACME automation.
- **Demo (0:20–7:00):** Show simulated Sectigo SCM EAB screen, switch Pebble to `pebble-config-eab.json`, run live `certbot --eab-kid --eab-hmac-key`.
- **Bugs & Fixes (7:00–11:00):** Base64URL padding errors, DV/OV directory mismatch, and EAB single-use re-registration failure.
