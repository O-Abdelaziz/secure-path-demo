FROM node:26-slim
WORKDIR /app
COPY package.json server.js ./
RUN npm install --production --no-package-lock
EXPOSE 3000
HEALTHCHECK CMD node -e "fetch('http://localhost:3000/health').then(r => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"
CMD ["node", "server.js"]
