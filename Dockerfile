FROM node:22-alpine
WORKDIR /app
COPY package.json server.js seed.js index.html ./
RUN mkdir -p /data && chown -R node:node /app /data
ENV NODE_ENV=production PORT=3000 DATA_DIR=/data TRUST_PROXY=1
# Les données (db.json, uploads, backups) vivent dans /data : monte un volume persistant ici.
VOLUME ["/data"]
USER node
EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD wget -qO- http://127.0.0.1:${PORT}/healthz || exit 1
CMD ["node", "server.js"]
