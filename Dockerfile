FROM node:lts
WORKDIR /usr/src/app
COPY package*.json ./
RUN pnpm install --only=production
COPY . ./
CMD [ "node" "app.js" ]