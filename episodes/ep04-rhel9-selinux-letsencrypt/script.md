# Episode 4: Let's Encrypt on Red Hat (RHEL 9) with Nginx & Apache
- **Hook (0:00–0:20):** Copy-pasting an Ubuntu Certbot guide onto Red Hat fails fast—because of EPEL, `firewalld`, and SELinux.
- **Demo (0:20–7:00):** Install EPEL + Certbot via `dnf`, configure `firewall-cmd`, issue cert, enable `certbot-renew.timer`.
- **Bugs & Fixes (7:00–11:00):** SELinux `httpd_t` denial (`restorecon`), `firewalld` blocking port 80, and unenabled systemd timer.
