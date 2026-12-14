# Sherflow installer for Windows (PowerShell). Safe to run again: it keeps your .env and updates the rest.
#   $env:DW_HUB_KEY = "your-key"; .\install.ps1     (the key is optional; get it from the Sherflow portal)
$ErrorActionPreference = "Stop"
$dir = if ($env:SHERFLOW_DIR) { $env:SHERFLOW_DIR } else { Join-Path $HOME "sherflow" }
$url = if ($env:DW_HUB_URL) { $env:DW_HUB_URL } else { "https://sherflow-cloud.netoptimise.co.uk" }
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
  Write-Host "Install Docker Desktop first: https://docs.docker.com/desktop/setup/install/windows-install/"; exit 1
}
New-Item -ItemType Directory -Force $dir | Out-Null
Set-Location $dir
@'
services:
  sherflow:
    image: ghcr.io/sherflow/sherflow:latest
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
  "DW_HUB_URL=$url`nDW_HUB_KEY=$($env:DW_HUB_KEY)" | Set-Content -Encoding utf8 .env
} elseif ($env:DW_HUB_KEY) {
  Write-Host "Keeping your existing $dir\.env. Edit DW_HUB_KEY there if the key changed."
}
docker compose pull
docker compose up -d
Write-Host ""
Write-Host "Sherflow is running in $dir."
Write-Host "1. Open http://localhost:8840 and choose a password."
Write-Host "2. Point your router's flow export (NetFlow, IPFIX or sFlow) at this machine, UDP port 2055."
Write-Host "3. Allow UDP port 2055 in Windows Firewall so your router can reach it."
