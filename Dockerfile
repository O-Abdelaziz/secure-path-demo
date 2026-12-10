FROM node:14
WORKDIR /app
COPY package.json server.js ./
RUN npm install --production --no-package-lock
EXPOSE 3000
CMD ["node", "server.js"]
