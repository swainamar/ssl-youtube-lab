# Episode 6: Let's Encrypt + IIS on Windows Server (`win-acme`)
- **Hook (0:00–0:20):** Windows IIS admins don't need to click through MMC and IIS bindings 8 times a year—`win-acme` automates the entire lifecycle.
- **Demo (0:20–8:00):** Download `wacs.exe`, run unattended PowerShell script against IIS Site ID 1, inspect IIS bindings and Task Scheduler.
- **Bugs & Fixes (8:00–12:00):** SNI binding lock, Task Scheduler privilege errors, and expired cert bloat in `LocalMachine\My`.
