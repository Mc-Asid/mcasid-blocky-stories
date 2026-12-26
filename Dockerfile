FROM node:20-bookworm-slim
ENV NODE_ENV=production PORT=10000 PLAYWRIGHT_BROWSERS_PATH=/ms-playwright DATA_DIR=/var/data/projects
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg python3 ca-certificates fonts-liberation unzip && rm -rf /var/lib/apt/lists/*
COPY source-bundle.zip /tmp/source-bundle.zip
RUN mkdir -p /app /var/data/projects && unzip -q /tmp/source-bundle.zip -d /tmp/bundle && cp -a /tmp/bundle/mcasid-blocky-stories/. /app/ && rm -rf /tmp/bundle /tmp/source-bundle.zip
WORKDIR /app
RUN npm install --omit=dev && npx playwright install --with-deps chromium
EXPOSE 10000
CMD ["npm","start"]
