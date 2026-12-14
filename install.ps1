# Sherflow installer for Windows (PowerShell). Safe to run again: it keeps your .env and updates the rest.
#   $env:SHERFLOW_HUB_KEY = "your-key"; .\install.ps1     (the key is optional; get it from the Sherflow portal)
$ErrorActionPreference = "Stop"
$dir = if ($env:SHERFLOW_DIR) { $env:SHERFLOW_DIR } else { Join-Path $HOME "sherflow" }
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Write-Host "Install Docker Desktop first: https://docs.docker.com/desktop/setup/install/windows-install/"; exit 1
}
New-Item -ItemType Directory -Force $dir | Out-Null
Set-Location $dir
@'
services:
  sherflow:
    image: ghcr.io/sherflow/sherflow:latest
    container_name: sherflow-collector
    restart: unless-stopped
    ports:
      - "127.0.0.1:8840:8840"
      - "2055:2055/udp"
      - "4739:4739/udp"
      - "6343:6343/udp"
    volumes:
      - sherflow-data:/data
    env_file: .env
volumes:
  sherflow-data:
'@ | Set-Content -Encoding utf8 docker-compose.yml
if (-not (Test-Path .env)) {
  $alphabet = "abcdefghijklmnopqrstuvwxyz0123456789"
  $rng = [System.Security.Cryptography.RandomNumberGenerator]::Create()
  $byte = New-Object byte[] 1
  $password = ""
  try {
    while ($password.Length -lt 16) {
      $rng.GetBytes($byte)
      # Reject the uneven remainder so every character is equally likely.
      if ($byte[0] -lt 252) { $password += $alphabet[$byte[0] % 36] }
    }
  } finally {
    $rng.Dispose()
  }
  New-Item -ItemType File .env | Out-Null
  $owner = [System.Security.Principal.WindowsIdentity]::GetCurrent().User
  $acl = New-Object System.Security.AccessControl.FileSecurity
  $acl.SetOwner($owner)
  $acl.SetAccessRuleProtection($true, $false)
  $acl.AddAccessRule([System.Security.AccessControl.FileSystemAccessRule]::new($owner, "FullControl", "Allow"))
  Set-Acl -Path .env -AclObject $acl
  "SHERFLOW_HUB_KEY=$($env:SHERFLOW_HUB_KEY)`nSHERFLOW_PASSWORD=$password" | Set-Content -Encoding utf8 .env
} elseif ($env:SHERFLOW_HUB_KEY) {
  Write-Host "Keeping your existing $dir\.env. Edit SHERFLOW_HUB_KEY there if the key changed."
}
docker compose pull
docker compose up -d
Write-Host ""
Write-Host "Sherflow is running in $dir."
Write-Host "Open http://localhost:8840 and sign in as admin with the password in .env"
Write-Host "Point your router's flow export (NetFlow, IPFIX or sFlow) at this machine, UDP port 2055."
Write-Host "Allow UDP port 2055 in Windows Firewall so your router can reach it."
