FROM node:26-alpine@sha256:454d0b047f8c94058fee4e5c4c05c6ff84eb61989321c334cbb6f343f295a9eb

RUN apk add --no-cache tini

WORKDIR /app

COPY package*.json ./

RUN npm ci --only=production --omit=dev

COPY . .

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["node", "index.js"]
