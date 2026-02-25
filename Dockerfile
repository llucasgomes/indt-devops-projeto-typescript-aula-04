# ---------- Builder ----------
FROM oven/bun:1-alpine AS builder

WORKDIR /app

COPY package.json bun.lockb* ./
RUN bun install

COPY . .
RUN bun run build


# ---------- Production ----------
FROM oven/bun:1-alpine AS production

WORKDIR /app

COPY package.json bun.lockb* ./
RUN bun install --production

COPY --from=builder /app/dist ./dist

EXPOSE 6060

CMD ["bun", "run", "dist/server.js"]