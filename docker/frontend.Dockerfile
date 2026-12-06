FROM node:20-alpine AS builder

WORKDIR /app

COPY pet-adoption-frontend/package*.json ./
RUN npm ci

COPY pet-adoption-frontend/ ./

ARG NEXT_PUBLIC_API_URL=https://pet-adoption-backend-qw1r.onrender.com
ENV NEXT_PUBLIC_API_URL=$NEXT_PUBLIC_API_URL
ENV REACT_APP_API_URL=$NEXT_PUBLIC_API_URL

RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/out /usr/share/nginx/html/pet-adoption-frontend
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
