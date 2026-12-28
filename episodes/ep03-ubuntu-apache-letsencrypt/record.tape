Output episodes/ep03-ubuntu-apache-letsencrypt/ep03-terminal.mp4
Source themes/youtube-dark.tape
Type "docker exec lab-ubuntu-apache apache2ctl -S"
Enter
Sleep 2s
Type "docker exec lab-ubuntu-apache certbot --apache --server https://pebble:14000/dir --no-verify-ssl -d example.com --non-interactive --agree-tos -m admin@example.com"
Enter
Sleep 4s
Type "docker exec lab-ubuntu-apache certbot renew --dry-run --no-verify-ssl"
Enter
Sleep 3s
