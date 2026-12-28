# Stop and remove all 5 SSL YouTube lab containers cleanly
foreach ($c in @("lab-pebble", "lab-challtestsrv", "lab-ubuntu-nginx", "lab-ubuntu-apache", "lab-rocky-rhel9")) {
    podman rm -f $c 2>$null | Out-Null
}
Write-Host "Stopped and removed all 5 SSL lab containers."
