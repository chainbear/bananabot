FROM node:26-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

RUN apk add --no-cache tini

WORKDIR /app

COPY package*.json ./

RUN npm ci --only=production --omit=dev

COPY . .

ENTRYPOINT ["/sbin/tini", "--"]
CMD ["node", "index.js"]
