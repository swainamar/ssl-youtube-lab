# Episode 7: GoDaddy SSL Automation on Linux (Nginx & Apache)
- **Hook (0:00–0:20):** GoDaddy is one of the most popular registrars—and one of the trickiest to automate for 100-day and 47-day SSL renewals.
- **Demo (0:20–7:00):** Walk through simulated GoDaddy API key portal, run `acme.sh --dns dns_gd`, and show the Nginx bundle concatenation step.
- **Bugs & Fixes (7:00–10:30):** HTTP 403 API eligibility error, missing `gd_bundle-g2-g1.crt`, and private key mismatch check.
