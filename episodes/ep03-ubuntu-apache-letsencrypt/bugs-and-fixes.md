# Episode 3: 3 Real-World Bugs & Fixes (Ubuntu + Apache + Let's Encrypt)
1. **`mod_ssl` Disabled:** Run `sudo a2enmod ssl && sudo systemctl restart apache2`.
2. **Duplicate Port 443 VirtualHost Conflict:** Audit with `apache2ctl -S` and remove conflicting default-ssl vhost.
3. **Incomplete Chain Warning:** Point `SSLCertificateFile` to `fullchain.pem` (not `cert.pem`) on Apache 2.4.8+.
