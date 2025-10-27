#!/bin/bash
echo "🏥 Health Check - Common Services"
echo "=================================="
check_service() {
    local service=$1
    local port=$2
    local container_name=$3
    if sudo docker ps --format '{{.Names}}' | grep -q "^${container_name}$"; then
        status=$(sudo docker inspect --format='{{.State.Status}}' ${container_name} 2>/dev/null)
        if [ "$status" == "running" ]; then
            echo "✅ $service: Running (port $port)"
        else
            echo "⚠️  $service: $status"
        fi
    else
        echo "❌ $service: Not found"
    fi
}
check_service "Traefik" "80,443,8080" "traefik"
check_service "Prometheus" "9090" "prometheus"
check_service "Grafana" "3000" "grafana"
check_service "Hazelcast" "5701" "hazelcast"
check_service "PostgreSQL" "5432" "postgresql"
check_service "MongoDB" "27017" "mongodb"
check_service "RabbitMQ" "5672,15672" "rabbitmq"
check_service "Kafka" "9092" "kafka"
check_service "Zookeeper" "2181" "zookeeper"
check_service "Elasticsearch" "9200" "elasticsearch"
check_service "Vault" "8200" "vault"
check_service "Jenkins" "8081" "jenkins"
check_service "Jira" "8083" "jira"
echo ""
echo "📊 Resumen de contenedores:"
sudo docker-compose ps 2>/dev/null | tail -n +3 | wc -l | xargs echo "Total de servicios definidos:"
echo ""
echo "🔗 URLs de acceso:"
echo "  - Traefik Dashboard: http://localhost:8080"
echo "  - Prometheus: http://localhost:9090"
echo "  - Grafana: http://localhost:3000 (admin/admin)"
echo "  - RabbitMQ Management: http://localhost:15672 (admin/admin123)"
echo "  - Jenkins: http://localhost:8081"
echo "  - Jira: http://localhost:8083"
echo "  - Vault: http://localhost:8200"
echo "  - Elasticsearch: http://localhost:9200"
