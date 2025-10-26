#!/bin/bash

# Script de backup para datos persistentes
# Realiza backup de bases de datos y configuraciones

set -e

BACKUP_DIR="./backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "================================"
echo "Backup de Datos de la Plataforma"
echo "================================"
echo "Directorio de backup: $BACKUP_DIR"
echo ""

# PostgreSQL
echo "Backing up PostgreSQL..."
docker exec postgresql pg_dump -U platform_user platform_db > "$BACKUP_DIR/postgresql_backup.sql"
echo "✓ PostgreSQL backup completado"

# MongoDB
echo "Backing up MongoDB..."
docker exec mongodb mongodump --username admin --password admin_password --out /backup
docker cp mongodb:/backup "$BACKUP_DIR/mongodb_backup"
echo "✓ MongoDB backup completado"

# Elasticsearch
echo "Backing up Elasticsearch indices..."
curl -X PUT "localhost:9200/_snapshot/backup" -H 'Content-Type: application/json' -d'
{
  "type": "fs",
  "settings": {
    "location": "/backup"
  }
}' 2>/dev/null || true
echo "✓ Elasticsearch snapshot configurado"

# Vault (si no está en modo dev)
echo "Backing up Vault..."
if [ -d "./vault_data" ]; then
    cp -r ./vault_data "$BACKUP_DIR/vault_backup"
    echo "✓ Vault backup completado"
else
    echo "⚠ Vault en modo dev - no requiere backup"
fi

# Configuraciones
echo "Backing up configuraciones..."
cp -r config "$BACKUP_DIR/config_backup"
cp docker-compose.yml "$BACKUP_DIR/"
cp .env "$BACKUP_DIR/.env.backup" 2>/dev/null || true
echo "✓ Configuraciones respaldadas"

# Comprimir backup
echo ""
echo "Comprimiendo backup..."
tar -czf "backups/backup_$(date +%Y%m%d_%H%M%S).tar.gz" -C "$BACKUP_DIR" .
rm -rf "$BACKUP_DIR"

echo "✓ Backup completado y comprimido"
echo ""
echo "================================"
echo "Backup disponible en: backups/"
ls -lh backups/*.tar.gz | tail -1
echo "================================"
# Variables de entorno para la plataforma
# Copiar este archivo a .env y ajustar los valores según necesidad

# PostgreSQL
POSTGRES_DB=platform_db
POSTGRES_USER=platform_user
POSTGRES_PASSWORD=change_this_password_in_production
POSTGRES_HOST=postgresql
POSTGRES_PORT=5432

# MongoDB
MONGO_INITDB_ROOT_USERNAME=admin
MONGO_INITDB_ROOT_PASSWORD=change_this_password_in_production
MONGO_INITDB_DATABASE=platform_db
MONGO_HOST=mongodb
MONGO_PORT=27017

# RabbitMQ
RABBITMQ_DEFAULT_USER=platform_user
RABBITMQ_DEFAULT_PASS=change_this_password_in_production
RABBITMQ_HOST=rabbitmq
RABBITMQ_PORT=5672
RABBITMQ_MANAGEMENT_PORT=15672

# Kafka
KAFKA_BROKER_ID=1
KAFKA_ZOOKEEPER_CONNECT=zookeeper:2181
KAFKA_HOST=kafka
KAFKA_PORT=9092

# Vault
VAULT_ADDR=http://vault:8200
VAULT_DEV_ROOT_TOKEN_ID=root-token
VAULT_TOKEN=root-token

# Grafana
GF_SECURITY_ADMIN_USER=admin
GF_SECURITY_ADMIN_PASSWORD=change_this_password_in_production

# Jenkins
JENKINS_ADMIN_ID=admin
JENKINS_ADMIN_PASSWORD=change_this_password_in_production

# Elasticsearch
ES_JAVA_OPTS=-Xms512m -Xmx512m

# Timezone
TZ=Europe/Madrid

