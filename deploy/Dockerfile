FROM docker.n8n.io/n8nio/n8n:latest

USER root
COPY workflows /opt/youtube-workflows
COPY deploy/entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh && chown -R node:node /opt/youtube-workflows /opt/entrypoint.sh

USER node
ENV N8N_PORT=5678
ENV GENERIC_TIMEZONE=Asia/Kolkata
ENV TZ=Asia/Kolkata

EXPOSE 5678
ENTRYPOINT ["/opt/entrypoint.sh"]
