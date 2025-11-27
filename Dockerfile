# Etapa 1: Construcción
FROM node:20-alpine as build
WORKDIR /app

# Instalar git para poder clonar el repo
RUN apk add --no-cache git

# Clonar el repositorio CursosUTC2
RUN git clone https://github.com/misaeltoa/CursosUTC2.git .

# Instalar dependencias y construir la app
RUN npm install
RUN npm run build -- --configuration production

# Etapa 2: Servidor Web (Nginx)
FROM nginx:alpine

# Copiamos los archivos compilados al servidor Nginx
COPY --from=build /app/dist/app-angular/browser /usr/share/nginx/html

# Exponer el puerto 80 para la web
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]