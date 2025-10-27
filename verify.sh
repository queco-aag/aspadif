#!/bin/bash

echo "=== Verificando estado de los contenedores ==="
sudo docker-compose ps

echo -e "\n=== Contenedores en ejecución ==="
sudo docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -E "NAME|traefik|prometheus|grafana|hazelcast"

echo -e "\n=== Logs de Traefik (últimas 20 líneas) ==="
sudo docker logs traefik --tail=20 2>&1

echo -e "\n=== Estado del servicio Traefik ==="
sudo docker inspect traefik --format='{{.State.Status}} - {{.State.Health.Status}}' 2>/dev/null || echo "Contenedor no encontrado o sin health check"

echo -e "\n=== Verificando configuración de Traefik ==="
if [ -f "./config/traefik/traefik.toml" ]; then
    echo "✓ traefik.toml existe"
    wc -l ./config/traefik/traefik.toml
else
    echo "✗ traefik.toml NO existe"
fi

echo -e "\n=== Puertos en uso ==="
sudo netstat -tulpn | grep -E ":80|:443|:8080|:8082|:8083" | grep -v "tcp6"

