#!/bin/bash

echo "🔍 VERIFICACIÓN DE ARCHIVOS DE CONFIGURACIÓN"
echo "=============================================="
echo ""

check_file() {
    local file=$1
    local name=$2

    if [ -f "$file" ]; then
        if [ -s "$file" ]; then
            lines=$(wc -l < "$file")
            size=$(du -h "$file" | cut -f1)
            echo "✅ $name"
            echo "   Ubicación: $file"
            echo "   Líneas: $lines | Tamaño: $size"
        else
            echo "⚠️  $name - ARCHIVO VACÍO"
            echo "   Ubicación: $file"
            return 1
        fi
    else
        echo "❌ $name - NO EXISTE"
        echo "   Debería estar en: $file"
        return 1
    fi
    echo ""
}

# Verificar archivos principales
check_file "./config/traefik/traefik.toml" "Traefik Config"
check_file "./config/prometheus/prometheus.yml" "Prometheus Config"
check_file "./config/hazelcast/hazelcast.xml" "Hazelcast Config"
check_file "./config/grafana/provisioning/datasources/datasources.yml" "Grafana Datasources"
check_file "./config/grafana/provisioning/dashboards/dashboard.yml" "Grafana Dashboards"
check_file "./docker-compose.yml" "Docker Compose"
check_file "./Makefile" "Makefile"

# Verificar scripts
echo "=========================================="
echo "  SCRIPTS DISPONIBLES"
echo "=========================================="
echo ""

check_script() {
    local script=$1
    local desc=$2

    if [ -f "$script" ]; then
        if [ -x "$script" ]; then
            echo "✅ $script - $desc (ejecutable)"
        else
            echo "⚠️  $script - $desc (no ejecutable)"
            echo "   Ejecuta: chmod +x $script"
        fi
    else
        echo "❌ $script - NO EXISTE"
    fi
}

check_script "./deploy-docker.sh" "Despliegue completo"
check_script "./health-check.sh" "Health check"
check_script "./diagnostico.sh" "Diagnóstico"
check_script "./fix-traefik.sh" "Reparación de Traefik"
check_script "./backup.sh" "Backup"
check_script "./verify.sh" "Verificación"

echo ""
echo "=========================================="
echo "  DIRECTORIOS"
echo "=========================================="
echo ""

check_dir() {
    local dir=$1
    local name=$2

    if [ -d "$dir" ]; then
        count=$(find "$dir" -maxdepth 1 -type f 2>/dev/null | wc -l)
        echo "✅ $name ($count archivos)"
    else
        echo "❌ $name - NO EXISTE"
    fi
}

check_dir "./config" "Configuración"
check_dir "./config/traefik" "Traefik"
check_dir "./config/prometheus" "Prometheus"
check_dir "./config/hazelcast" "Hazelcast"
check_dir "./config/grafana" "Grafana"
check_dir "./logs" "Logs"
check_dir "./backups" "Backups"

echo ""
echo "=========================================="
echo "  CONTENIDO DE ARCHIVOS CLAVE"
echo "=========================================="

# Mostrar primeras líneas de traefik.toml
echo ""
echo ">>> config/traefik/traefik.toml (primeras 10 líneas):"
head -10 ./config/traefik/traefik.toml 2>/dev/null || echo "No se pudo leer"

# Mostrar primeras líneas de prometheus.yml
echo ""
echo ">>> config/prometheus/prometheus.yml (primeras 10 líneas):"
head -10 ./config/prometheus/prometheus.yml 2>/dev/null || echo "No se pudo leer"

echo ""
echo "=============================================="
echo "✅ VERIFICACIÓN COMPLETA"
echo "=============================================="
echo ""
echo "Si todos los archivos están ✅, puedes:"
echo "  1. Levantar servicios: sudo make up"
echo "  2. Verificar estado: sudo docker-compose ps"
echo "  3. Ver logs: sudo docker logs traefik"
echo ""

