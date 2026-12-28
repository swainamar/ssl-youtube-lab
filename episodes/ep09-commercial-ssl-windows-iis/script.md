# Episode 9: Sectigo & GoDaddy Commercial SSL on Windows IIS (PFX & PowerShell)
- **Hook (0:00–0:20):** Importing commercial `.crt` files into Windows IIS by hand is error-prone—here is a 20-line PowerShell script for zero-downtime PFX swaps.
- **Demo (0:20–7:00):** Build `.pfx` with OpenSSL `-legacy`, run `commercial-pfx-iis-swap.ps1`, verify binding in IIS Manager.
- **Bugs & Fixes (7:00–11:00):** OpenSSL 3 cipher rejection, `certutil -repairstore`, and wrong certificate store for intermediates.
