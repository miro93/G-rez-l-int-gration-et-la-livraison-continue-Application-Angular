FROM node:20.19.0-alpine as build

WORKDIR /app

COPY ./package.json ./package-lock.json ./

RUN npm ci
COPY . .
RUN npm run build

FROM nginx:1.27-alpine

COPY ./nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/dist/olympic-games-starter/browser /app
