#!/bin/sh
# Sherflow installer for Linux and macOS. Safe to run again: it keeps your .env and updates the rest.
#   SHERFLOW_HUB_KEY=your-key sh install.sh          (the key is optional; get it from the Sherflow portal)
#   SHERFLOW_DIR=/opt/sherflow sh install.sh   (default: ~/sherflow)
set -eu
dir="${SHERFLOW_DIR:-$HOME/sherflow}"
docker compose version >/dev/null 2>&1 || { echo "Install Docker with the compose plugin first: https://docs.docker.com/get-docker/" >&2; exit 1; }
mkdir -p "$dir" && cd "$dir"
cat > docker-compose.yml <<'YAML'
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
YAML
if [ ! -f .env ]; then
  umask 077
  password=
  # Filtering random bytes can leave fewer than 16 characters; retry if needed.
  until [ "${#password}" -eq 16 ]; do
    password=$(head -c 24 /dev/urandom | base64 | tr -dc a-z0-9 | head -c 16)
  done
  printf 'SHERFLOW_HUB_KEY=%s\nSHERFLOW_PASSWORD=%s\n' "${SHERFLOW_HUB_KEY:-}" "$password" > .env
elif [ -n "${SHERFLOW_HUB_KEY:-}" ]; then
  echo "Keeping your existing $dir/.env. Edit SHERFLOW_HUB_KEY there if the key changed."
fi
docker compose pull
docker compose up -d
echo
echo "Sherflow is running in $dir."
echo "Open http://localhost:8840 and sign in as admin with the password in .env"
echo "Point your router's flow export (NetFlow, IPFIX or sFlow) at this machine, UDP port 2055."
