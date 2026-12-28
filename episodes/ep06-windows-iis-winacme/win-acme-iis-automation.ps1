# Episode 6: Unattended Let's Encrypt + IIS Automation using win-acme (wacs.exe)
# Run in an elevated PowerShell prompt on Windows Server with IIS installed.

$WacsExe = "C:\Tools\win-acme\wacs.exe"
$SiteId = 1
$Email = "admin@example.com"
$AcmeServer = "https://pebble:14000/dir" # Replace with Let's Encrypt Production URL in prod

& $WacsExe `
  --baseuri $AcmeServer `
  --source iis `
  --siteid $SiteId `
  --installation iis `
  --emailaddress $Email `
  --accepttos `
  --unattended

# Verify the scheduled renewal task created by win-acme
Get-ScheduledTask -TaskName "*win-acme*" | Format-Table TaskName, State, TaskPath
