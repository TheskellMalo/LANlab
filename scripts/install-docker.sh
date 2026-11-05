#!/usr/bin/env bash
set -euo pipefail

SUDO=""
TARGET_USER="${SUDO_USER:-$USER}"
if [ "$(id -u)" -ne 0 ]; then
  SUDO="sudo"
fi

if ! command -v docker >/dev/null 2>&1; then
  $SUDO apt-get update
  $SUDO apt-get install -y ca-certificates curl
  $SUDO install -m 0755 -d /etc/apt/keyrings
  $SUDO curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
  $SUDO chmod a+r /etc/apt/keyrings/docker.asc
  echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | $SUDO tee /etc/apt/sources.list.d/docker.list >/dev/null
  $SUDO apt-get update
  $SUDO apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi

$SUDO systemctl enable --now docker
$SUDO usermod -aG docker "$TARGET_USER"

$SUDO docker network create proxy 2>/dev/null || true
$SUDO docker network create DBSQL 2>/dev/null || true

$SUDO docker --version
$SUDO docker compose version
echo "Reseaux:"
$SUDO docker network ls --format '{{.Name}}' | grep -E '^(proxy|DBSQL)$' || true
echo "OK. Recharge la session (newgrp docker ou reconnexion) pour utiliser docker sans sudo."
