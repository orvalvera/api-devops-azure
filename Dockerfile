FROM node:24-alpine

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY --chown=node:node index.js ./

ARG APP_REVISION=local
ENV NODE_ENV=production APP_REVISION=$APP_REVISION PORT=3000
EXPOSE 3000

USER node
CMD ["node", "index.js"]
