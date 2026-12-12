#!/bin/sh
set -e

if [ -d "/opt/youtube-workflows" ]; then
  EXISTING_COUNT=$(n8n list:workflow 2>/dev/null | grep -c "YouTube" || true)
  if [ "$EXISTING_COUNT" -eq 0 ]; then
    echo "Importing 9 YouTube monetization workflows into n8n..."
    n8n import:workflow --separate --input=/opt/youtube-workflows || true
  else
    echo "YouTube workflows already exist in database ($EXISTING_COUNT found); skipping duplicate import."
  fi
fi

exec n8n start
