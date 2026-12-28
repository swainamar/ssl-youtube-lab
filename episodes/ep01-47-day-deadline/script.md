# Episode 1: The 47-Day SSL Deadline Explained — Why Manual Renewals Are Dead

| Scene | Timestamp | Voiceover Narration | Visual Asset | Callout |
| :--- | :--- | :--- | :--- | :--- |
| 1 | 0:00–0:25 | If you still renew SSL certificates by hand once a year, that workflow is officially on a countdown. Maximum validity already dropped to 200 days, hits 100 days on March 15, 2027, and drops to 47 days in March 2029. | `ep01-timeline.png` | `398d → 200d → 100d → 47d` |
| 2 | 0:25–2:00 | At 47 days, renewing at two-thirds lifetime means rotating every certificate roughly every 31 days—nearly 12 times a year. Worse, domain validation reuse drops to just 10 days. | `openssl-audit.sh` terminal capture | `10-day DCV reuse` |
| 3 | 2:00–4:30 | The fix is ACME—Automatic Certificate Management Environment. HTTP-01 works for public web servers, while DNS-01 handles wildcards and internal apps behind firewalls. | Architecture diagram | `HTTP-01 vs DNS-01` |
| 4 | 4:30–7:00 | Commercial CAs like Sectigo now automate via ACME with External Account Binding, Windows IIS uses win-acme or PowerShell, and Boomi automates keystores via API. | 10-episode playlist card | `10-Episode Series` |
| 5 | 7:00–8:30 | In Episode 2, we spin up a live Ubuntu and Nginx lab and automate Let's Encrypt end-to-end—including 3 production bugs and fixes. | Episode 2 preview clip | `Next: Ep 02` |

## YouTube Publishing Kit
- **Title:** 47-Day SSL Certificates Are Coming — Why Manual Renewals Will Break Your Servers
- **Description (No angle brackets):**
  SSL and TLS certificate lifetimes are shrinking under CA/Browser Forum Ballot SC-081v3: 200 days in 2026, 100 days on March 15, 2027, and 47 days on March 15, 2029. Watch this kickoff episode for the renewal math, HTTP-01 vs. DNS-01, and our 10-episode automation roadmap across Let's Encrypt, GoDaddy, Sectigo, Ubuntu, RHEL, Windows IIS, Nginx, Apache, and Boomi.
