FROM node:20-alpine
WORKDIR /app
COPY app/package.json ./
COPY app/package-lock.json ./
RUN npm ci --production
COPY app/app.js ./
EXPOSE 8080
CMD ["node", "app.js"]
