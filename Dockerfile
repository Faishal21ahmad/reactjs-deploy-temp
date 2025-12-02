# Tahap build: gunakan Node.js untuk build React

# Tahap build: gunakan Node.js untuk build React
FROM node:20-alpine AS builder
WORKDIR /app
COPY app/package*.json ./
RUN npm install
COPY app/ .
RUN npm run build

# Tahap production: gunakan Nginx stable-alpine, jalankan sebagai user non-root
FROM nginx:stable-alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]