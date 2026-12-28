# Episode 9: Zero-Downtime Commercial SSL (.pfx) Import & IIS Binding Swap
# Requires elevated PowerShell + WebAdministration module.

param(
    [string]$PfxPath = "C:\Certs\example.com.pfx",
    [string]$SiteName = "Default Web Site",
    [string]$HostHeader = "example.com"
)

$Password = ConvertTo-SecureString -String "ChangeMeStrongPass!" -Force -AsPlainText

# 1. Import PFX into LocalMachine\My
$Cert = Import-PfxCertificate -FilePath $PfxPath -CertStoreLocation "Cert:\LocalMachine\My" -Password $Password
Write-Host "Imported Thumbprint: $($Cert.Thumbprint)"

# 2. Swap IIS HTTPS binding cleanly without deleting the site
Import-Module WebAdministration
$Binding = Get-WebBinding -Name $SiteName -Protocol "https" -Port 443 -HostHeader $HostHeader
if (-not $Binding) {
    New-WebBinding -Name $SiteName -Protocol "https" -Port 443 -HostHeader $HostHeader -SslFlags 1
    $Binding = Get-WebBinding -Name $SiteName -Protocol "https" -Port 443 -HostHeader $HostHeader
}
$Binding.AddSslCertificate($Cert.Thumbprint, "My")
Write-Host "Updated IIS HTTPS binding for $HostHeader successfully."
