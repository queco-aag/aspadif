#!/bin/bash

echo "🔄 Replicando contenedores del proyecto Common..."

# Detener todos los contenedores
echo "⏹️  Deteniendo contenedores..."
sudo docker-compose down

# Verificar archivos de configuración
echo "📝 Verificando archivos de configuración..."

# Crear directorio de logs si no existe
mkdir -p logs

# Verificar traefik.toml
if [ ! -s "./config/traefik/traefik.toml" ]; then
    echo "⚠️  Advertencia: traefik.toml está vacío o no existe"
fi

# Verificar prometheus.yml
if [ ! -s "./config/prometheus/prometheus.yml" ]; then
    echo "⚠️  Advertencia: prometheus.yml está vacío o no existe"
fi

# Verificar hazelcast.xml
if [ ! -s "./config/hazelcast/hazelcast.xml" ]; then
    echo "⚠️  Advertencia: hazelcast.xml está vacío o no existe"
fi

# Levantar contenedores
echo "🚀 Levantando contenedores..."
sudo docker-compose up -d

# Esperar un poco
sleep 5

# Mostrar estado
echo ""
echo "📊 Estado de los contenedores:"
sudo docker-compose ps

echo ""
echo "✅ Proceso completado"
echo ""
echo "Para ver los logs de un servicio específico:"
echo "  sudo docker-compose logs -f [servicio]"
echo ""
echo "Servicios disponibles:"
echo "  - traefik (http://localhost:8080)"
echo "  - prometheus (http://localhost:9090)"
echo "  - grafana (http://localhost:3000)"
echo "  - rabbitmq (http://localhost:15672)"
echo "  - jenkins (http://localhost:8081)"
echo "  - jira (http://localhost:8083)"

