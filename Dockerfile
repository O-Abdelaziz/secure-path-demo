FROM node:14
WORKDIR /app
COPY package.json server.js ./
RUN npm install --production --no-package-lock
EXPOSE 3000
HEALTHCHECK CMD curl -fs http://localhost:3000/health || exit 1
CMD ["node", "server.js"]
