#!/bin/bash

# Script de monitoreo de servicios
# Muestra el estado de salud de todos los servicios

set -e

# Colores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo "================================"
echo "Estado de Salud de la Plataforma"
echo "================================"
echo ""

check_service() {
    local name=$1
    local url=$2

    echo -n "Verificando $name... "

    if curl -s --max-time 5 "$url" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ OK${NC}"
        return 0
    else
        echo -e "${RED}✗ ERROR${NC}"
        return 1
    fi
}

# Verificar servicios
echo "Verificando servicios HTTP/HTTPS:"
echo ""

check_service "Jenkins       " "http://localhost:8080"
check_service "Jira          " "http://localhost:8081"
check_service "Grafana       " "http://localhost:3000"
check_service "Prometheus    " "http://localhost:9090"
check_service "Kibana        " "http://localhost:5601"
check_service "Traefik       " "http://localhost:8888"
check_service "RabbitMQ      " "http://localhost:15672"
check_service "Elasticsearch " "http://localhost:9200"
check_service "Vault         " "http://localhost:8200"

echo ""
echo "Verificando bases de datos:"
echo ""

# PostgreSQL
if nc -z localhost 5432 2>/dev/null; then
    echo -e "PostgreSQL:     ${GREEN}✓ OK${NC}"
else
    echo -e "PostgreSQL:     ${RED}✗ ERROR${NC}"
fi

# MongoDB
if nc -z localhost 27017 2>/dev/null; then
    echo -e "MongoDB:        ${GREEN}✓ OK${NC}"
else
    echo -e "MongoDB:        ${RED}✗ ERROR${NC}"
fi

echo ""
echo "Verificando servicios de mensajería:"
echo ""

# Kafka
if nc -z localhost 9093 2>/dev/null; then
    echo -e "Kafka:          ${GREEN}✓ OK${NC}"
else
    echo -e "Kafka:          ${RED}✗ ERROR${NC}"
fi

# RabbitMQ AMQP
if nc -z localhost 5672 2>/dev/null; then
    echo -e "RabbitMQ AMQP:  ${GREEN}✓ OK${NC}"
else
    echo -e "RabbitMQ AMQP:  ${RED}✗ ERROR${NC}"
fi

# Hazelcast
if nc -z localhost 5701 2>/dev/null; then
    echo -e "Hazelcast:      ${GREEN}✓ OK${NC}"
else
    echo -e "Hazelcast:      ${RED}✗ ERROR${NC}"
fi

echo ""
echo "================================"
echo "Uso de recursos:"
echo "================================"
echo ""

if command -v docker &> /dev/null; then
    docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}" | head -15
fi

echo ""
echo "================================"

