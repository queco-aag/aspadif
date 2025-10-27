#!/bin/bash
BACKUP_DIR="./backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.tar.gz"
echo "📦 Creando backup de volúmenes Docker..."
mkdir -p ${BACKUP_DIR}
# Backup de volúmenes
sudo docker run --rm \
  -v common_prometheus-data:/data/prometheus \
  -v common_grafana-data:/data/grafana \
  -v common_postgres-data:/data/postgres \
  -v common_mongodb-data:/data/mongodb \
  -v ${PWD}/backups:/backup \
  alpine tar czf /backup/backup_${TIMESTAMP}.tar.gz /data
echo "✅ Backup creado: ${BACKUP_FILE}"
ls -lh ${BACKUP_FILE}
