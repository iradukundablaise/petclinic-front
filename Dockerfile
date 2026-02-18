FROM node:23 AS build

WORKDIR /app
RUN npm uninstall -g angular-cli @angular/cli && \
    npm cache clean --force && \
    npm install -g @angular/cli@latest

COPY package.json package-lock.json . 
RUN npm install
COPY . . 
RUN ng build --configuration=production

FROM nginx:1.28.2-alpine3.23
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80