FROM node:20-alpine

WORKDIR /app

COPY pet-adoption-backend/package*.json ./
RUN npm ci --omit=dev

COPY pet-adoption-backend/src ./src

ENV NODE_ENV=production
EXPOSE 5000

CMD ["node", "src/index.js"]
