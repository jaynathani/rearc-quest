FROM node:26-alpine

ENV NODE_ENV=production
WORKDIR /app

# Copying this first so the dependencies only get reinstalled when they change
COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

# Files are owned by root, so making sure the app user is unable to modify them
COPY src ./src
COPY bin ./bin

USER node
EXPOSE 3000
CMD ["node", "src/000.js"]