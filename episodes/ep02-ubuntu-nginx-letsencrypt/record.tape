Output episodes/ep02-ubuntu-nginx-letsencrypt/ep02-terminal.mp4
Source themes/youtube-dark.tape
Type "docker exec lab-ubuntu-nginx nginx -t"
Enter
Sleep 2s
Type "docker exec lab-ubuntu-nginx certbot --nginx --server https://pebble:14000/dir --no-verify-ssl -d example.com --non-interactive --agree-tos -m admin@example.com"
Enter
Sleep 4s
Type "docker exec lab-ubuntu-nginx openssl x509 -in /etc/letsencrypt/live/example.com/fullchain.pem -noout -subject -issuer -dates"
Enter
Sleep 3s
Type "docker exec lab-ubuntu-nginx certbot renew --dry-run --no-verify-ssl"
Enter
Sleep 4s
