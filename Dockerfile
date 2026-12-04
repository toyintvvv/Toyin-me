FROM node:20-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app

# better-sqlite3 may need native compilation on platforms without a prebuilt binary.
RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund

COPY --chown=node:node . .
RUN mkdir -p /data && chown -R node:node /data /app

ENV PORT=3000
ENV SQLITE_PATH=/data/data.sqlite
EXPOSE 3000

USER node
CMD ["node", "src/server.js"]
