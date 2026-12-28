# Episode 10: Boomi Enterprise SSL Renewal Automation (Keystores & AtomSphere API)
- **Hook (0:00–0:20):** Boomi Shared Web Servers and API listeners break silently when SSL certs expire—and at 47 days, manual keystore swaps won't scale.
- **Demo (0:20–8:00):** Convert renewed PEM to PKCS12, inspect with `keytool`, query/upload via AtomSphere API, and walk through `Manage → Atom Management → Shared Web Server` using the simulated UI.
- **Bugs & Fixes (8:00–12:00):** `PKIX path building failed`, forgotten Atom/Molecule restart, and PKCS12 alias/password mismatch.
