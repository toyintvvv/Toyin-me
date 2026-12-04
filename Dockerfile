FROM node:20-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app

# The GitHub repository only needs this Dockerfile and the project ZIP.
COPY M-Toyin-Cloud-Railway-ROOT-FIX-v2.zip /tmp/project.zip

# Extract the ZIP directly into /app and verify package.json is present.
RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip python3 make g++ \
    && unzip -q /tmp/project.zip -d /app \
    && rm -f /tmp/project.zip \
    && test -f /app/package.json \
    && rm -rf /var/lib/apt/lists/*

RUN npm install --omit=dev --no-audit --no-fund \
    && mkdir -p /data \
    && chown -R node:node /app /data

ENV PORT=3000
ENV SQLITE_PATH=/data/data.sqlite
EXPOSE 3000

USER node
CMD ["npm", "start"]
