#!/bin/sh

# Iniciar Spring Boot con BD h2 embebida en segundo plano
echo "Iniciando la aplicacion SPring Boot y la base de datos"
java -jar /app/inventario.jar &

# Bucle de espera (Wait-for-it) para resolver el retraso de 15 segundos
echo "Esperando a que Spring Boot esté listo en el puerto 5000"
while ! curl -s http://localhost:5000/health > /dev/null; do
    echo "Esperando Spring Boot, reintento en 3 segundos"
    sleep 3
done

echo "Spring Boot encendido, Levnatnado Ngnix"

nginx -g "daemon off;"