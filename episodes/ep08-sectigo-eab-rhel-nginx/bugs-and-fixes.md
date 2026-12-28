# Episode 8: 3 Real-World Bugs & Fixes (Sectigo ACME + EAB)
1. **Invalid Base64URL HMAC Key:** Strip trailing `=` padding or whitespace when pasting into `--eab-hmac-key`.
2. **Wrong ACME Directory URL (DV vs. OV vs. EV):** Match the exact Sectigo product endpoint (`.../v2/DV`, `.../v2/OV`, or `.../v2/EV`).
3. **Single-Use EAB Token Rejected on Re-Run:** Register the ACME account once; subsequent renewals reuse the stored account key without re-submitting EAB.
