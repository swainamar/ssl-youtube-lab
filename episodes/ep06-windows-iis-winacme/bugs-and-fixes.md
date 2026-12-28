# Episode 6: 3 Real-World Bugs & Fixes (Windows Server + IIS + win-acme)
1. **IIS SNI Binding Lock:** Ensure "Require Server Name Indication (SNI)" is enabled on multi-host `:443` bindings.
2. **Task Scheduler Access Denied:** Run the `win-acme` scheduled task as `SYSTEM` with "Run with highest privileges" checked.
3. **Stale Expired Certs Piling Up:** Enable `win-acme` certificate store cleanup (`Cleanup = true` in `settings.json`).
