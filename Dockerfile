FROM node:20-bookworm-slim

ENV NODE_ENV=production
WORKDIR /app

# better-sqlite3 may need native compilation during installation.
RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 make g++ \
    && rm -rf /var/lib/apt/lists/*

# The repository root must contain package.json and package-lock.json (if present).
COPY package*.json ./
RUN npm install --omit=dev --no-audit --no-fund

# Copy the application source after dependencies are installed.
COPY . .

RUN mkdir -p /data \
    && chown -R node:node /app /data

ENV PORT=3000
ENV SQLITE_PATH=/data/data.sqlite
EXPOSE 3000

USER node
CMD ["npm", "start"]
