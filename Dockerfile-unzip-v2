FROM node:20-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app

# Install unzip and native build tools required by better-sqlite3 if needed.
RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

# This must match the exact ZIP filename committed to the GitHub repo.
COPY M-Toyin-Cloud-Railway-ROOT-FIX-v2.zip /tmp/m-toyin-cloud.zip

# Extract the project first, so package.json exists before npm install.
RUN unzip -q /tmp/m-toyin-cloud.zip -d /app \
    && test -f /app/package.json \
    && rm /tmp/m-toyin-cloud.zip

RUN npm install --omit=dev --no-audit --no-fund

RUN mkdir -p /data \
    && chown -R node:node /app /data

ENV PORT=3000
ENV SQLITE_PATH=/data/data.sqlite
EXPOSE 3000

USER node
CMD ["node", "src/server.js"]
