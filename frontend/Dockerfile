# syntax=docker/dockerfile:1

# ---------- deps ----------
FROM node:20 AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci || npm install

# ---------- dev: hot reload (codigo montado via volume) ----------
FROM deps AS dev
COPY . .
EXPOSE 3000
CMD ["npm", "run", "dev"]

# ---------- build: next build ----------
FROM deps AS build
ARG NEXT_PUBLIC_API_URL
ENV NEXT_PUBLIC_API_URL=$NEXT_PUBLIC_API_URL
COPY . .
RUN npm run build

# ---------- prod ----------
# Usa o modo "standalone" do Next (next.config.ts): só o servidor e as
# dependências que ele realmente usa, sem node_modules inteiro nem .next/cache.
FROM node:20-slim AS prod
WORKDIR /app
ENV NODE_ENV=production \
    HOSTNAME=0.0.0.0 \
    PORT=3000
COPY --from=build --chown=node:node /app/public ./public
COPY --from=build --chown=node:node /app/.next/standalone ./
COPY --from=build --chown=node:node /app/.next/static ./.next/static
USER node
EXPOSE 3000
CMD ["node", "server.js"]
