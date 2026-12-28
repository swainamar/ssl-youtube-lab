# Episode 5: Wildcard & Internal SSL via DNS-01 (`acme.sh` on Linux)
- **Hook (0:00–0:20):** What if your server sits behind a corporate firewall with port 80 closed—or you need a `*.example.com` wildcard? DNS-01 is the answer.
- **Demo (0:20–7:00):** Install `acme.sh`, explain `_acme-challenge` TXT records, run `--issue --dns`, install cert with `--reloadcmd`.
- **Bugs & Fixes (7:00–11:00):** Propagation timeout (`--dnssleep`), missing API token in cron, and permission issues on `--reloadcmd`.
