# Episode 4: 3 Real-World Bugs & Fixes (RHEL 9 / Rocky 9)
1. **SELinux `Permission denied` reading cert:** Run `sudo restorecon -Rv /etc/letsencrypt` and verify context with `ls -lZ`.
2. **`firewalld` Dropping HTTP-01:** Run `sudo firewall-cmd --permanent --add-service=http --add-service=https && sudo firewall-cmd --reload`.
3. **Certbot Renewal Timer Inactive on RHEL:** Enable explicitly with `sudo systemctl enable --now certbot-renew.timer`.
