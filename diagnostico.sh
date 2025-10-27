#!/bin/bash

echo "=================================================="
echo "   DIAGNÓSTICO COMPLETO - TRAEFIK Y SERVICIOS"
echo "=================================================="
echo ""

# Función para separar secciones
section() {
    echo ""
    echo "=========================================="
    echo "  $1"
    echo "=========================================="
}

# 1. Verificar Docker
section "1. VERIFICANDO DOCKER"
docker --version
docker-compose --version

# 2. Verificar archivos de configuración
section "2. ARCHIVOS DE CONFIGURACIÓN"

echo -n "traefik.toml: "
if [ -f "./config/traefik/traefik.toml" ] && [ -s "./config/traefik/traefik.toml" ]; then
    echo "✅ OK ($(wc -l < ./config/traefik/traefik.toml) líneas)"
else
    echo "❌ FALTA O VACÍO"
fi

echo -n "prometheus.yml: "
if [ -f "./config/prometheus/prometheus.yml" ] && [ -s "./config/prometheus/prometheus.yml" ]; then
    echo "✅ OK ($(wc -l < ./config/prometheus/prometheus.yml) líneas)"
else
    echo "❌ FALTA O VACÍO"
fi

echo -n "hazelcast.xml: "
if [ -f "./config/hazelcast/hazelcast.xml" ] && [ -s "./config/hazelcast/hazelcast.xml" ]; then
    echo "✅ OK ($(wc -l < ./config/hazelcast/hazelcast.xml) líneas)"
else
    echo "❌ FALTA O VACÍO"
fi

# 3. Verificar contenedores
section "3. ESTADO DE CONTENEDORES"
sudo docker-compose ps

# 4. Contenedores específicos
section "4. CONTENEDORES PRINCIPALES"
for container in traefik prometheus grafana hazelcast; do
    if sudo docker ps --format '{{.Names}}' | grep -q "^${container}$"; then
        status=$(sudo docker inspect --format='{{.State.Status}}' ${container} 2>/dev/null)
        uptime=$(sudo docker inspect --format='{{.State.StartedAt}}' ${container} 2>/dev/null)
        echo "✅ $container: $status (Iniciado: $uptime)"
    else
        echo "❌ $container: NO ENCONTRADO"
    fi
done

# 5. Logs de Traefik
section "5. LOGS DE TRAEFIK (últimas 30 líneas)"
if sudo docker ps --format '{{.Names}}' | grep -q "^traefik$"; then
    sudo docker logs traefik --tail=30 2>&1
else
    echo "❌ Contenedor traefik no está corriendo"
fi

# 6. Puertos en uso
section "6. PUERTOS EN USO"
echo "Puerto 80 (HTTP):"
sudo lsof -i :80 2>/dev/null || echo "  Libre"
echo "Puerto 443 (HTTPS):"
sudo lsof -i :443 2>/dev/null || echo "  Libre"
echo "Puerto 8080 (Traefik Dashboard):"
sudo lsof -i :8080 2>/dev/null || echo "  Libre"

# 7. Verificar conectividad
section "7. VERIFICAR CONECTIVIDAD"
echo -n "Traefik Dashboard (http://localhost:8080): "
if curl -s -o /dev/null -w "%{http_code}" http://localhost:8080 2>/dev/null | grep -q "200\|404"; then
    echo "✅ ACCESIBLE"
else
    echo "❌ NO ACCESIBLE"
fi

echo -n "Prometheus (http://localhost:9090): "
if curl -s -o /dev/null -w "%{http_code}" http://localhost:9090 2>/dev/null | grep -q "200\|404"; then
    echo "✅ ACCESIBLE"
else
    echo "❌ NO ACCESIBLE"
fi

echo -n "Grafana (http://localhost:3000): "
if curl -s -o /dev/null -w "%{http_code}" http://localhost:3000 2>/dev/null | grep -q "200\|404\|302"; then
    echo "✅ ACCESIBLE"
else
    echo "❌ NO ACCESIBLE"
fi

# 8. Verificar red Docker
section "8. REDES DOCKER"
sudo docker network ls | grep common

# 9. Verificar volúmenes
section "9. VOLÚMENES DOCKER"
sudo docker volume ls | grep common

# 10. Errores comunes
section "10. ERRORES EN LOGS"
if sudo docker ps --format '{{.Names}}' | grep -q "^traefik$"; then
    echo "Buscando errores en logs de Traefik:"
    sudo docker logs traefik 2>&1 | grep -i "error\|fatal\|fail" | tail -10 || echo "  No se encontraron errores recientes"
fi

echo ""
echo "=================================================="
echo "   FIN DEL DIAGNÓSTICO"
echo "=================================================="
echo ""
echo "💡 Si Traefik tiene errores, ejecuta:"
echo "   sudo docker logs traefik -f"
echo ""
echo "💡 Para reiniciar Traefik:"
echo "   sudo docker-compose restart traefik"
echo ""
echo "💡 Para reiniciar todo:"
echo "   sudo make restart"
echo ""

