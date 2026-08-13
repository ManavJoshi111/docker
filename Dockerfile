FROM node:24-alpine3.23

WORKDIR /usr/src/app

RUN npm install -g pnpm@10.10.0

COPY package.json pnpm-lock.yaml ./

RUN pnpm install --frozen-lockfile

COPY index.js index.js

EXPOSE 3000

CMD ["node", "index.js"]