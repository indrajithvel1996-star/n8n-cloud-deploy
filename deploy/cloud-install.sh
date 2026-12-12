#!/usr/bin/env bash
set -euo pipefail

# 1-command installer for any free Ubuntu/Debian cloud VM (Oracle Always Free, AWS Free Tier, etc.)
echo "=== Installing Docker & Docker Compose ==="
sudo apt-get update -y
sudo apt-get install -y docker.io docker-compose-v2
sudo systemctl enable --now docker

echo "=== Starting n8n & Auto-Importing All 9 YouTube Workflows ==="
docker build -t n8n-youtube-agent -f deploy/Dockerfile .
docker volume create n8n_cloud_data
docker rm -f n8n-youtube-agent 2>/dev/null || true
docker run -d \
  --name n8n-youtube-agent \
  --restart unless-stopped \
  -p 5678:5678 \
  -e N8N_SECURE_COOKIE=false \
  -e GENERIC_TIMEZONE=Asia/Kolkata \
  -v n8n_cloud_data:/home/node/.n8n \
  n8n-youtube-agent

echo "Done! Open http://$(curl -s ifconfig.me):5678 in your browser."
