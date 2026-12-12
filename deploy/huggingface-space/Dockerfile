FROM docker.n8n.io/n8nio/n8n:latest

USER root
COPY workflows /opt/youtube-workflows
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh && chown -R 1000:1000 /home/node/.n8n /opt/youtube-workflows /opt/entrypoint.sh

USER node
ENV N8N_PORT=7860
ENV N8N_HOST=0.0.0.0
ENV N8N_PROTOCOL=https
ENV N8N_SECURE_COOKIE=false
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true
ENV GENERIC_TIMEZONE=Asia/Kolkata
ENV TZ=Asia/Kolkata

EXPOSE 7860
ENTRYPOINT ["/opt/entrypoint.sh"]
