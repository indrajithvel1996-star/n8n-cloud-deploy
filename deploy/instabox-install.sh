#!/usr/bin/env bash
set -euo pipefail

# Run this script INSIDE your InstaBox cloud shell (`npx instabox@latest sh`)
# Persistent data on InstaBox lives under /data
mkdir -p /data/n8n-youtube-agent/workflows /data/n8n_data
cd /data/n8n-youtube-agent

cat > docker-compose.yml <<'EOF'
services:
  n8n:
    image: docker.n8n.io/n8nio/n8n:latest
    container_name: n8n-youtube-instabox
    restart: unless-stopped
    ports:
      - "5678:5678"
    environment:
      - N8N_HOST=0.0.0.0
      - N8N_PORT=5678
      - N8N_PROTOCOL=https
      - N8N_SECURE_COOKIE=false
      - GENERIC_TIMEZONE=Asia/Kolkata
      - TZ=Asia/Kolkata
    volumes:
      - /data/n8n_data:/home/node/.n8n
      - /data/n8n-youtube-agent/workflows:/opt/youtube-workflows:ro
EOF

docker compose up -d
echo "Waiting 12s for n8n to initialize..."
sleep 12

# Auto-import all 9 YouTube workflows if copied into /data/n8n-youtube-agent/workflows
if ls /data/n8n-youtube-agent/workflows/*.json 1> /dev/null 2>&1; then
  docker exec n8n-youtube-instabox n8n import:workflow --separate --input=/opt/youtube-workflows
  echo "All YouTube workflows imported!"
else
  echo "Copy your 9 workflow JSON files into /data/n8n-youtube-agent/workflows and re-run import."
fi

echo "Next (outside InstaBox): run 'instabox port publish <your-box-name> 5678 --name n8n-youtube' to get your HTTPS URL!"
