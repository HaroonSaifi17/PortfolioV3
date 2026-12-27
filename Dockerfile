FROM oven/bun:1.5.0 AS bun-cli
FROM node:22-bookworm AS build
WORKDIR /app/src
COPY --from=bun-cli /usr/local/bin/bun /usr/local/bin/bun
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY . ./
RUN bun run build

FROM node:22-bookworm-slim
WORKDIR /usr/app
COPY --from=build /app/src/dist/portfolio-v3/ ./
USER node
CMD ["node", "./server/server.mjs"]
EXPOSE 4000
