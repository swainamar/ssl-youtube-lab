# Episode 2: 3 Real-World Bugs & Fixes (Ubuntu + Nginx + Let's Encrypt)
1. **Port 80 Blocked (`Timeout during connect`):** Open port 80/443 with `sudo ufw allow 80/tcp && sudo ufw allow 443/tcp`.
2. **Missing `server_name` (`Could not automatically find a matching server block`):** Replace `server_name _;` with `server_name example.com www.example.com;`.
3. **Stale In-Memory Cert After Renewal:** Add `--deploy-hook "systemctl reload nginx"` to force Nginx to load the renewed cert.
