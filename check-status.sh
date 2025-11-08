#!/bin/bash

echo "=== Estado de Servicios de Aplicación ==="
echo ""

# Verificar si docker-compose está ejecutándose
if ! sudo docker-compose -f docker-compose-app.yml ps &> /dev/null; then
    echo "❌ Docker Compose no está ejecutando servicios"
    exit 1
fi

# Mostrar estado de servicios
echo "📋 Estado de Contenedores:"
sudo docker-compose -f docker-compose-app.yml ps

echo ""
echo "🔍 Verificación de PostgreSQL:"
if sudo docker ps | grep -q "sportsclub-postgres"; then
    POSTGRES_STATUS=$(sudo docker inspect -f '{{.State.Status}}' sportsclub-postgres 2>/dev/null || echo "no existe")
    echo "   Estado: $POSTGRES_STATUS"

    if [ "$POSTGRES_STATUS" = "running" ]; then
        echo "   ✅ PostgreSQL está corriendo"

        # Verificar versión
        POSTGRES_VERSION=$(sudo docker exec sportsclub-postgres postgres --version 2>/dev/null || echo "No se pudo obtener")
        echo "   Versión: $POSTGRES_VERSION"

        # Verificar logs recientes
        echo ""
        echo "   📝 Últimas 5 líneas de logs:"
        sudo docker logs sportsclub-postgres --tail 5 2>&1 | sed 's/^/      /'
    else
        echo "   ⚠️  PostgreSQL no está corriendo"
        echo ""
        echo "   📝 Últimas 10 líneas de logs:"
        sudo docker logs sportsclub-postgres --tail 10 2>&1 | sed 's/^/      /'
    fi
else
    echo "   ❌ Contenedor de PostgreSQL no existe"
fi

echo ""
echo "🏗️  Servicios en construcción:"
sudo docker ps -a --format "table {{.Names}}\t{{.Status}}" | grep -i "build\|creat" || echo "   Ninguno"

echo ""
echo "✅ Servicios activos:"
sudo docker ps --format "table {{.Names}}\t{{.Status}}" | tail -n +2 || echo "   Ninguno"

echo ""
echo "💾 Volúmenes de datos:"
sudo docker volume ls | grep -E "common|postgres" || echo "   Ninguno"

