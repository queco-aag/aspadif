#!/bin/bash

# Script de despliegue para Kubernetes
# Autor: Platform Team
# Descripción: Despliega todos los servicios de la plataforma en Kubernetes

set -e

echo "==================================="
echo "Despliegue de Plataforma - Kubernetes"
echo "==================================="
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

# Verificar que kubectl está instalado
if ! command -v kubectl &> /dev/null; then
    log_error "kubectl no está instalado. Por favor, instala kubectl primero."
    exit 1
fi

# Verificar conexión al cluster
if ! kubectl cluster-info &> /dev/null; then
    log_error "No se puede conectar al cluster de Kubernetes."
    log_error "Verifica tu configuración con: kubectl config view"
    exit 1
fi

NAMESPACE="platform"

# Función para esperar a que un deployment esté listo
wait_for_deployment() {
    local deployment=$1
    log_info "Esperando a que $deployment esté listo..."
    kubectl wait --for=condition=available --timeout=300s deployment/$deployment -n $NAMESPACE 2>/dev/null || true
}

# Función para desplegar un servicio
deploy_service() {
    local service=$1
    log_info "Desplegando $service..."
    kubectl apply -f k8s/$service.yaml
}

# Menú de opciones
echo ""
echo "Selecciona una opción de despliegue:"
echo "1) Desplegar todos los servicios"
echo "2) Desplegar solo bases de datos (PostgreSQL, MongoDB)"
echo "3) Desplegar solo mensajería (Kafka, RabbitMQ)"
echo "4) Desplegar solo monitoreo (Prometheus, Grafana)"
echo "5) Desplegar servicios de desarrollo (Jenkins, Jira)"
echo "6) Desplegar Vault"
echo "7) Desplegar Traefik"
echo "8) Ver estado de los servicios"
echo "9) Eliminar todos los servicios"
echo "10) Salir"
echo ""
read -p "Opción: " option

case $option in
    1)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        log_info "Desplegando todos los servicios..."
        kubectl apply -f k8s/

        log_info "Esperando a que los servicios estén listos..."
        sleep 5
        ;;
    2)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "postgresql"
        deploy_service "mongodb"

        wait_for_deployment "postgresql"
        wait_for_deployment "mongodb"
        ;;
    3)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "kafka"
        deploy_service "rabbitmq"

        wait_for_deployment "zookeeper"
        wait_for_deployment "kafka"
        wait_for_deployment "rabbitmq"
        ;;
    4)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "prometheus"
        deploy_service "grafana"

        wait_for_deployment "prometheus"
        wait_for_deployment "grafana"
        ;;
    5)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "jenkins"
        deploy_service "jira"

        wait_for_deployment "jenkins"
        wait_for_deployment "jira"
        ;;
    6)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "vault"
        wait_for_deployment "vault"
        ;;
    7)
        log_info "Creando namespace..."
        kubectl apply -f k8s/namespace.yaml

        deploy_service "traefik"
        wait_for_deployment "traefik"
        ;;
    8)
        log_info "Estado de los servicios en namespace $NAMESPACE:"
        echo ""
        kubectl get all -n $NAMESPACE
        exit 0
        ;;
    9)
        log_warn "Esto eliminará todos los servicios y datos del namespace $NAMESPACE."
        read -p "¿Estás seguro? (s/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Ss]$ ]]; then
            log_info "Eliminando namespace $NAMESPACE..."
            kubectl delete namespace $NAMESPACE
            log_info "Limpieza completada."
        fi
        exit 0
        ;;
    10)
        log_info "Saliendo..."
        exit 0
        ;;
    *)
        log_error "Opción inválida."
        exit 1
        ;;
esac

echo ""
log_info "Despliegue completado!"
echo ""
log_info "Verificando estado de los pods..."
kubectl get pods -n $NAMESPACE

echo ""
log_info "Para acceder a los servicios, usa port-forward:"
echo ""
echo "kubectl port-forward -n $NAMESPACE svc/grafana 3000:3000"
echo "kubectl port-forward -n $NAMESPACE svc/prometheus 9090:9090"
echo "kubectl port-forward -n $NAMESPACE svc/jenkins 8080:8080"
echo "kubectl port-forward -n $NAMESPACE svc/vault 8200:8200"
echo ""
log_info "Para ver logs: kubectl logs -n $NAMESPACE deployment/[servicio] -f"
log_info "Para ver todos los recursos: kubectl get all -n $NAMESPACE"
# Plataforma de Infraestructura con Docker y Kubernetes

Esta plataforma incluye todos los servicios necesarios para un entorno de desarrollo y producción completo.

## 🚀 Servicios Incluidos

- **Jenkins**: CI/CD (puerto 8080)
- **Jira**: Gestión de proyectos (puerto 8081)
- **Kafka + Zookeeper**: Mensajería distribuida (puertos 9092-9093, 2181)
- **PostgreSQL**: Base de datos relacional (puerto 5432)
- **MongoDB**: Base de datos NoSQL (puerto 27017)
- **Hazelcast**: Cache distribuido (puerto 5701)
- **RabbitMQ**: Message broker (puertos 5672, 15672)
- **Elasticsearch + Kibana**: Búsqueda y análisis (puertos 9200, 5601)
- **Vault**: Gestión de secretos y credenciales (puerto 8200)
- **Traefik**: Reverse proxy y load balancer (puertos 80, 443, 8888)
- **Prometheus + Grafana**: Monitoreo y métricas (puertos 9090, 3000)
- **Node Exporter + cAdvisor**: Métricas de sistema y contenedores

## 📋 Prerequisitos

### Para Docker Compose
- Docker 20.10 o superior
- Docker Compose v2.0 o superior
- Mínimo 8GB RAM (recomendado 16GB)
- 50GB de espacio en disco

### Para Kubernetes
- Kubernetes 1.24 o superior (minikube, k3s, o cluster en la nube)
- kubectl configurado
- Helm 3 (opcional)

## 🐳 Despliegue con Docker Compose

### Inicio rápido

```bash
# Clonar o navegar al directorio del proyecto
cd /home/queco/Workspaces/Common/Common

# Iniciar todos los servicios
docker-compose up -d

# Ver logs
docker-compose logs -f

# Detener servicios
docker-compose down

# Detener y eliminar volúmenes
docker-compose down -v
```

### Inicio selectivo de servicios

```bash
# Solo bases de datos
docker-compose up -d postgresql mongodb

# Solo mensajería
docker-compose up -d kafka rabbitmq

# Solo monitoreo
docker-compose up -d prometheus grafana
```

## ☸️ Despliegue con Kubernetes

### Despliegue completo

```bash
# Crear namespace
kubectl apply -f k8s/namespace.yaml

# Desplegar todos los servicios
kubectl apply -f k8s/

# Verificar despliegue
kubectl get all -n platform

# Ver logs de un servicio
kubectl logs -n platform deployment/jenkins -f
```

### Despliegue selectivo

```bash
# Solo bases de datos
kubectl apply -f k8s/postgresql.yaml
kubectl apply -f k8s/mongodb.yaml

# Solo Kafka
kubectl apply -f k8s/kafka.yaml

# Solo monitoreo
kubectl apply -f k8s/prometheus.yaml
kubectl apply -f k8s/grafana.yaml
```

### Acceso a servicios

```bash
# Port-forward para acceder localmente
kubectl port-forward -n platform svc/grafana 3000:3000
kubectl port-forward -n platform svc/prometheus 9090:9090
kubectl port-forward -n platform svc/jenkins 8080:8080
kubectl port-forward -n platform svc/vault 8200:8200
```

## 🔐 Credenciales por Defecto

### PostgreSQL
- Usuario: `platform_user`
- Password: `platform_password`
- Base de datos: `platform_db`
- Puerto: 5432

### MongoDB
- Usuario: `admin`
- Password: `admin_password`
- Base de datos: `platform_db`
- Puerto: 27017

### RabbitMQ
- Usuario: `platform_user`
- Password: `platform_password`
- Management UI: http://localhost:15672

### Grafana
- Usuario: `admin`
- Password: `admin`
- URL: http://localhost:3000

### Vault
- Root Token: `root-token` (solo desarrollo)
- URL: http://localhost:8200

### Jenkins
- URL: http://localhost:8080
- Usuario: Configurar en primer inicio

### Jira
- URL: http://localhost:8081
- Configurar en primer inicio

## 📊 URLs de Acceso (Docker Compose)

| Servicio | URL | Credenciales |
|----------|-----|--------------|
| Jenkins | http://localhost:8080 | Configurar |
| Jira | http://localhost:8081 | Configurar |
| Grafana | http://localhost:3000 | admin/admin |
| Prometheus | http://localhost:9090 | - |
| Kibana | http://localhost:5601 | - |
| Traefik Dashboard | http://localhost:8888 | - |
| RabbitMQ Management | http://localhost:15672 | platform_user/platform_password |
| Elasticsearch | http://localhost:9200 | - |
| Vault | http://localhost:8200 | Token: root-token |

## 🔧 Configuración de Vault

```bash
# Inicializar Vault (en producción)
export VAULT_ADDR='http://localhost:8200'
vault operator init

# Login con root token (desarrollo)
vault login root-token

# Crear secretos
vault kv put secret/postgresql username=platform_user password=platform_password
vault kv put secret/mongodb username=admin password=admin_password
vault kv put secret/rabbitmq username=platform_user password=platform_password

# Leer secretos
vault kv get secret/postgresql
```

## 📈 Monitoreo con Prometheus y Grafana

1. Acceder a Grafana: http://localhost:3000
2. Login con admin/admin
3. Prometheus ya está configurado como datasource
4. Importar dashboards:
   - Node Exporter: Dashboard ID 1860
   - Docker Monitoring: Dashboard ID 893
   - Kafka: Dashboard ID 7589
   - RabbitMQ: Dashboard ID 10991

## 🔍 Elasticsearch y Kibana

```bash
# Crear un índice de prueba
curl -X PUT "localhost:9200/test-index" -H 'Content-Type: application/json' -d'
{
  "settings": {
    "number_of_shards": 1
  }
}
'

# Acceder a Kibana
# http://localhost:5601
```

## 🐰 RabbitMQ

```bash
# Crear una cola
curl -u platform_user:platform_password -X PUT http://localhost:15672/api/queues/%2F/test-queue

# Publicar un mensaje
curl -u platform_user:platform_password -X POST http://localhost:15672/api/exchanges/%2F/amq.default/publish \
  -H 'Content-Type: application/json' \
  -d '{"properties":{},"routing_key":"test-queue","payload":"Hello World","payload_encoding":"string"}'
```

## 📝 Kafka

```bash
# Crear un topic (dentro del contenedor)
docker exec -it kafka kafka-topics --create --topic test-topic --bootstrap-server localhost:9092

# Listar topics
docker exec -it kafka kafka-topics --list --bootstrap-server localhost:9092

# Producir mensajes
docker exec -it kafka kafka-console-producer --topic test-topic --bootstrap-server localhost:9092

# Consumir mensajes
docker exec -it kafka kafka-console-consumer --topic test-topic --from-beginning --bootstrap-server localhost:9092
```

## 🛠️ Mantenimiento

### Backup de datos

```bash
# PostgreSQL
docker exec postgresql pg_dump -U platform_user platform_db > backup.sql

# MongoDB
docker exec mongodb mongodump --username admin --password admin_password --out /backup
```

### Limpieza

```bash
# Docker Compose - Eliminar todo
docker-compose down -v
docker system prune -a

# Kubernetes - Eliminar namespace
kubectl delete namespace platform
```

## 🚨 Troubleshooting

### Problemas de memoria
Si los servicios no inician, aumenta la memoria de Docker:
- Docker Desktop: Settings > Resources > Memory (mínimo 8GB)

### Puertos en uso
Verifica que los puertos no estén ocupados:
```bash
sudo netstat -tulpn | grep -E '(8080|8081|5432|27017|9092|5672|9200|3000|9090)'
```

### Logs de servicios
```bash
# Docker Compose
docker-compose logs [servicio] -f

# Kubernetes
kubectl logs -n platform deployment/[servicio] -f
```

## 📚 Documentación Adicional

- [Jenkins](https://www.jenkins.io/doc/)
- [Jira](https://confluence.atlassian.com/jira)
- [Kafka](https://kafka.apache.org/documentation/)
- [PostgreSQL](https://www.postgresql.org/docs/)
- [MongoDB](https://docs.mongodb.com/)
- [RabbitMQ](https://www.rabbitmq.com/documentation.html)
- [Elasticsearch](https://www.elastic.co/guide/en/elasticsearch/reference/current/index.html)
- [Vault](https://www.vaultproject.io/docs)
- [Traefik](https://doc.traefik.io/traefik/)
- [Prometheus](https://prometheus.io/docs/)
- [Grafana](https://grafana.com/docs/)
- [Hazelcast](https://docs.hazelcast.com/)

## 🔒 Seguridad en Producción

**⚠️ IMPORTANTE**: Las credenciales por defecto son solo para desarrollo.

Para producción:
1. Cambiar todas las contraseñas
2. Usar secretos de Kubernetes o Vault
3. Habilitar TLS/SSL en todos los servicios
4. Configurar network policies
5. Implementar RBAC apropiado
6. Usar imágenes específicas (no `latest`)
7. Escanear imágenes por vulnerabilidades
8. Configurar límites de recursos

## 📄 Licencia

Este proyecto es un template de infraestructura. Cada servicio tiene su propia licencia.

