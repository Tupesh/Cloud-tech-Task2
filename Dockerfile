FROM node:lts-alpine AS build-stage

WORKDIR /app

COPY vuejs-webapp-sample/package*.json ./

RUN npm install

COPY vuejs-webapp-sample/ ./

RUN npm run build


#serving in nginx

FROM nginx:alpine AS production

WORKDIR /usr/share/nginx/html

COPY --from=build-stage /app/dist/ ./

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]