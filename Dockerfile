# Stage 1: dependencies stage

FROM node:24-alpine3.23 AS dependencies

WORKDIR /usr/src/app

ARG PNPM_VERSION=10.10.0

RUN npm i -g pnpm@$PNPM_VERSION

COPY package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile --prod

COPY index.js index.js

# Stage 2: runtime stage

FROM node:24-alpine3.23 AS runtime

WORKDIR /usr/src/app

RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup && \
    chown -R appuser:appgroup /usr/src/app

USER appuser

COPY --from=dependencies /usr/src/app ./

EXPOSE 3000

CMD ["node", "index.js"]