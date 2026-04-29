FROM node:lts
WORKDIR /usr/src/app
RUN corepack enable
RUN corepack prepare pnpm@10.33.2 --activate
COPY package*.json pnpm-lock.yaml ./
RUN pnpm install --only=production
COPY . ./
CMD [ "node" "app.js" ]