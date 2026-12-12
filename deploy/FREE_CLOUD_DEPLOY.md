# Lifetime Free Cloud Server Deployment Guide

All 9 YouTube workflows in `workflows/` can run 100% free on the cloud. Choose the option that fits how you want to run them:

---

## Comparison: Lifetime Free Options

| Platform | Cost | Sleeps / Auto-Pause? | Best For |
|---|---|---|---|
| **Oracle Cloud Always Free (OCI)** | $0 forever | **No (True 24/7)** | Running all scheduled workflows (`01`, `02`, `04`, `05`, `08`, `09`) nonstop 24/7 |
| **InstaBox (`instabox.sh`)** | Free Tier (4 vCPU, 8 GB RAM, 20 GB disk) | **Pauses after 30 min idle** | Running workflows on-demand, Form Triggers (`03`, `07`), and quick cloud testing |
| **Hugging Face Spaces + Supabase Postgres** | $0 free tier (2 vCPU, 16 GB RAM) | Sleeps only after long zero-traffic | Zero-card Docker cloud hosting without managing a Linux VM |

---

## Option A: InstaBox (`instabox.sh`)

1. On your computer, open a terminal in this project folder and start an InstaBox cloud shell:
   ```bash
   npx instabox@latest sh
   ```
2. Copy the `workflows/` folder and `deploy/instabox-install.sh` to `/data/n8n-youtube-agent/` on your InstaBox machine, then run:
   ```bash
   bash /data/n8n-youtube-agent/instabox-install.sh
   ```
3. Publish port `5678` from your local terminal to get a public HTTPS URL:
   ```bash
   instabox port publish <your-machine-name> 5678 --name "n8n-youtube"
   ```
4. Open the generated `https://5678-...` URL in your browser (note: InstaBox free tier pauses after 30 minutes of inactivity, so wake the box before triggering manual runs).

---

## Option B: True 24/7 Lifetime Free Server (Oracle Cloud Always Free Ubuntu VM)

1. Create an **Always Free Ampere ARM / AMD Ubuntu** instance in Oracle Cloud Console and open TCP port `5678` (or `80/443` with Caddy) in your OCI Security List + `ufw`.
2. SSH into your server, upload/clone this project folder, and run:
   ```bash
   bash deploy/cloud-install.sh
   ```
3. Open `http://<YOUR_ORACLE_PUBLIC_IP>:5678` — all 9 YouTube workflows are already imported automatically!

---

## Option C: Hugging Face Spaces + Free Supabase Postgres (No Credit Card)

1. Create a free project on **Supabase**, open **Connect -> Session Pooler (IPv4)** (important: Hugging Face Spaces uses IPv4, so use the `pooler.supabase.com` host and `postgres.<project-ref>` username, NOT the direct IPv6 `db.*.supabase.co` host).
2. Create a new **Blank Docker Space** on **Hugging Face Spaces** and upload the entire contents of `deploy/huggingface-space/` (`Dockerfile`, `README.md`, `entrypoint.sh`, and `workflows/`).
3. Add these **Space Secrets** in **Settings -> Variables and secrets**:
   - `DB_TYPE` = `postgresdb`
   - `DB_POSTGRESDB_HOST` = `aws-0-<region>.pooler.supabase.com`
   - `DB_POSTGRESDB_PORT` = `5432` (Session Pooler) or `6543` (Transaction Pooler)
   - `DB_POSTGRESDB_DATABASE` = `postgres`
   - `DB_POSTGRESDB_USER` = `postgres.<your-project-ref>`
   - `DB_POSTGRESDB_PASSWORD` = `<your-supabase-db-password>`
   - `DB_POSTGRESDB_SSL_REJECT_UNAUTHORIZED` = `false`
   - `N8N_ENCRYPTION_KEY` = `<random-32-char-secret>`
   - `WEBHOOK_URL` = `https://<your-hf-username>-<your-space-name>.hf.space`
4. Your cloud n8n launches on port `7860` with all 9 YouTube workflows automatically imported once into Supabase Postgres (and `entrypoint.sh` skips re-importing on restarts so workflows never duplicate).
