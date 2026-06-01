FROM maven:3.9-eclipse-temurin-21-alpine AS builder

WORKDIR /build

# Copiar solo el pom.xml primero para aprovechar la cahé de dependencias
COPY app/pom.xml .
RUN mvn dependency:go-offline

# Copiar el código fuente y compilar el .jar
COPY app/src ./src
RUN mvn clean package -DskipTests

# --------------------------------------------------------------

FROM eclipse-temurin:21-jre-alpine

LABEL   author="Edwin" \
        version="1.0.0" \
        description="Docker image for Spring Boot application with Nginx"

WORKDIR  /app

# Instalar Nginx y curl (necesario para el wait-for-it del script)
RUN apk update && apk add --no-cache nginx curl

# Limpiar la configuración por defecto de Nginx
RUN rm -f /etc/nginx/http.d/default.conf /etc/nginx/conf.d/default.conf

# Copiar las configuraciones para orquestar Nginx y Java
COPY default.conf /etc/nginx/http.d/default.conf

# Copiar el .jar compilado desde la etapa anterior
COPY --from=builder /build/target/*.jar /app/inventario.jar


# Declarar el punto de montaje fisico para persistir H2
VOLUME ["/app/data"]

# Documentar y abrir el puerto de cara al cliente
EXPOSE 80

# Lanzar Spring Boot, esperar el health check y luego iniciar Nginx
ENTRYPOINT ["/bin/sh", "-c", "java -jar /app/inventario.jar & echo 'Iniciando la aplicacion SPring Boot y la base de datos' ; echo 'Esperando a que Spring Boot este listo en el puerto 5000' ; while ! curl -s http://localhost:5000/health > /dev/null; do echo 'Esperando Spring Boot, reintento en 3 segundos'; sleep 3; done ; echo 'Spring Boot encendido, Levnatnado Ngnix' ; nginx -g 'daemon off;'"]