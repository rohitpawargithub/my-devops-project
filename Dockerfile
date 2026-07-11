# Dockerfile
FROM node:18-alpine AS build
WORKDIR /app
COPY package.json .
RUN npm install --production

FROM node:18-alpine
WORKDIR /app
COPY --from=build /app /app
COPY app.js .
EXPOSE 3000
CMD ["node", "app.js"]
