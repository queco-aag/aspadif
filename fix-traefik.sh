#!/bin/bash

echo "🔧 REPARACIÓN DE TRAEFIK"
echo "========================"
echo ""

# 1. Detener Traefik
echo "⏹️  Deteniendo Traefik..."
sudo docker-compose stop traefik
sudo docker rm traefik 2>/dev/null || true

# 2. Verificar configuración
echo ""
echo "📝 Verificando traefik.toml..."
if [ ! -s "./config/traefik/traefik.toml" ]; then
    echo "⚠️  traefik.toml está vacío o no existe. Recreando..."

    cat > ./config/traefik/traefik.toml << 'EOF'
[global]
  checkNewVersion = true
  sendAnonymousUsage = false

[log]
  level = "INFO"
  filePath = "/var/log/traefik/traefik.log"

[accessLog]
  filePath = "/var/log/traefik/access.log"

[api]
  dashboard = true
  insecure = true

[entryPoints]
  [entryPoints.web]
    address = ":80"

  [entryPoints.websecure]
    address = ":443"

  [entryPoints.traefik]
    address = ":8080"

[providers]
  [providers.docker]
    endpoint = "unix:///var/run/docker.sock"
    exposedByDefault = false
    network = "common-network"

  [providers.file]
    directory = "/etc/traefik/dynamic"
    watch = true

[metrics]
  [metrics.prometheus]
    buckets = [0.1, 0.3, 1.2, 5.0]
    addEntryPointsLabels = true
    addServicesLabels = true
    entryPoint = "traefik"

[ping]
  entryPoint = "traefik"
EOF
    echo "✅ traefik.toml recreado"
else
    echo "✅ traefik.toml existe y tiene contenido"
fi

# 3. Verificar directorio de logs
echo ""
echo "📁 Verificando directorio de logs..."
mkdir -p ./logs
chmod 755 ./logs
echo "✅ Directorio de logs listo"

# 4. Verificar permisos de Docker socket
echo ""
echo "🔐 Verificando permisos de Docker socket..."
ls -la /var/run/docker.sock

# 5. Levantar Traefik
echo ""
echo "🚀 Levantando Traefik..."
sudo docker-compose up -d traefik

# 6. Esperar un poco
echo ""
echo "⏳ Esperando 5 segundos..."
sleep 5

# 7. Verificar estado
echo ""
echo "📊 Estado de Traefik:"
sudo docker ps --filter "name=traefik" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

# 8. Mostrar logs
echo ""
echo "📜 Logs de Traefik (últimas 20 líneas):"
sudo docker logs traefik --tail=20 2>&1

# 9. Verificar accesibilidad
echo ""
echo "🌐 Verificando accesibilidad..."
sleep 2

if curl -s http://localhost:8080/api/version > /dev/null 2>&1; then
    echo "✅ Traefik Dashboard accesible en http://localhost:8080"
    echo ""
    echo "Versión de Traefik:"
    curl -s http://localhost:8080/api/version | grep -o '"Version":"[^"]*"' || echo "No se pudo obtener versión"
else
    echo "⚠️  Traefik Dashboard no responde en http://localhost:8080"
    echo ""
    echo "Posibles causas:"
    echo "  1. El contenedor aún está iniciando (espera 10-20 segundos más)"
    echo "  2. Hay un error en la configuración"
    echo "  3. El puerto 8080 está ocupado"
    echo ""
    echo "Ejecuta para ver logs en tiempo real:"
    echo "  sudo docker logs traefik -f"
fi

echo ""
echo "✅ Proceso de reparación completado"
echo ""

