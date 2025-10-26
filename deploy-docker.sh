#!/bin/bash

# Script de despliegue para Docker Compose
# Autor: Platform Team
# Descripción: Despliega todos los servicios de la plataforma usando Docker Compose

set -e

echo "================================"
echo "Despliegue de Plataforma - Docker"
echo "================================"
echo ""

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para mostrar mensajes
log_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Verificar que Docker está instalado
if ! command -v docker &> /dev/null; then
    log_error "Docker no está instalado. Por favor, instala Docker primero."
    exit 1
fi

# Verificar que Docker Compose está instalado
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    log_error "Docker Compose no está instalado. Por favor, instala Docker Compose primero."
    exit 1
fi

# Verificar recursos del sistema
TOTAL_MEM=$(free -g | awk '/^Mem:/{print $2}')
if [ "$TOTAL_MEM" -lt 8 ]; then
    log_warn "Memoria total del sistema: ${TOTAL_MEM}GB. Se recomienda al menos 8GB."
    read -p "¿Deseas continuar de todos modos? (s/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Ss]$ ]]; then
        exit 1
    fi
fi

# Crear directorios necesarios
log_info "Creando directorios de configuración..."
mkdir -p config/hazelcast config/prometheus config/grafana/provisioning/datasources config/traefik

# Verificar que los archivos de configuración existen
if [ ! -f "config/prometheus/prometheus.yml" ]; then
    log_warn "Archivo config/prometheus/prometheus.yml no encontrado. Se creará uno básico."
fi

if [ ! -f "config/hazelcast/hazelcast.xml" ]; then
    log_warn "Archivo config/hazelcast/hazelcast.xml no encontrado. Se creará uno básico."
fi

# Menú de opciones
echo ""
echo "Selecciona una opción de despliegue:"
echo "1) Desplegar todos los servicios"
echo "2) Desplegar solo bases de datos (PostgreSQL, MongoDB)"
echo "3) Desplegar solo mensajería (Kafka, RabbitMQ)"
echo "4) Desplegar solo monitoreo (Prometheus, Grafana)"
echo "5) Desplegar servicios de desarrollo (Jenkins, Jira)"
echo "6) Detener todos los servicios"
echo "7) Detener y eliminar volúmenes"
echo "8) Ver logs"
echo "9) Salir"
echo ""
read -p "Opción: " option

case $option in
    1)
        log_info "Desplegando todos los servicios..."
        docker-compose up -d
        ;;
    2)
        log_info "Desplegando bases de datos..."
        docker-compose up -d postgresql mongodb
        ;;
    3)
        log_info "Desplegando servicios de mensajería..."
        docker-compose up -d zookeeper kafka rabbitmq
        ;;
    4)
        log_info "Desplegando servicios de monitoreo..."
        docker-compose up -d prometheus grafana node-exporter cadvisor
        ;;
    5)
        log_info "Desplegando servicios de desarrollo..."
        docker-compose up -d jenkins jira
        ;;
    6)
        log_info "Deteniendo todos los servicios..."
        docker-compose down
        log_info "Servicios detenidos."
        exit 0
        ;;
    7)
        log_warn "Esto eliminará todos los volúmenes y datos persistentes."
        read -p "¿Estás seguro? (s/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Ss]$ ]]; then
            log_info "Deteniendo servicios y eliminando volúmenes..."
            docker-compose down -v
            log_info "Limpieza completada."
        fi
        exit 0
        ;;
    8)
        log_info "Mostrando logs (Ctrl+C para salir)..."
        docker-compose logs -f
        exit 0
        ;;
    9)
        log_info "Saliendo..."
        exit 0
        ;;
    *)
        log_error "Opción inválida."
        exit 1
        ;;
esac

# Esperar a que los servicios estén listos
log_info "Esperando a que los servicios inicien..."
sleep 10

# Verificar estado de los servicios
log_info "Verificando estado de los servicios..."
docker-compose ps

echo ""
log_info "Despliegue completado!"
echo ""
echo "================================"
echo "URLs de acceso:"
echo "================================"
echo "Jenkins:          http://localhost:8080"
echo "Jira:             http://localhost:8081"
echo "Grafana:          http://localhost:3000 (admin/admin)"
echo "Prometheus:       http://localhost:9090"
echo "Kibana:           http://localhost:5601"
echo "Traefik:          http://localhost:8888"
echo "RabbitMQ:         http://localhost:15672 (platform_user/platform_password)"
echo "Vault:            http://localhost:8200 (token: root-token)"
echo "================================"
echo ""
log_info "Para ver los logs: docker-compose logs -f [servicio]"
log_info "Para detener: docker-compose down"

