#!/bin/sh
# Sherflow installer for Linux and macOS. Safe to run again: it keeps your .env and updates the rest.
#   DW_HUB_KEY=your-key sh install.sh          (the key is optional; get it from the Sherflow portal)
#   SHERFLOW_DIR=/opt/sherflow sh install.sh   (default: ~/sherflow)
set -eu
dir="${SHERFLOW_DIR:-$HOME/sherflow}"
url="${DW_HUB_URL:-https://sherflow-cloud.netoptimise.co.uk}"
docker compose version >/dev/null 2>&1 || { echo "Install Docker with the compose plugin first: https://docs.docker.com/get-docker/" >&2; exit 1; }
mkdir -p "$dir" && cd "$dir"
cat > docker-compose.yml <<'YAML'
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
YAML
if [ ! -f .env ]; then
  umask 077
  printf 'DW_HUB_URL=%s\nDW_HUB_KEY=%s\n' "$url" "${DW_HUB_KEY:-}" > .env
elif [ -n "${DW_HUB_KEY:-}" ]; then
  echo "Keeping your existing $dir/.env. Edit DW_HUB_KEY there if the key changed."
fi
docker compose pull
docker compose up -d
echo
echo "Sherflow is running in $dir."
echo "1. Open http://localhost:8840 and choose a password."
echo "2. Point your router's flow export (NetFlow, IPFIX or sFlow) at this machine, UDP port 2055."
