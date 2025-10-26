# Guía de Inicio Rápido

## 1. Inicialización

```bash
# Clonar o navegar al proyecto
cd /home/queco/Workspaces/Common/Common

# Inicializar entorno
make init

# Editar variables de entorno
nano .env
```

## 2. Despliegue con Docker Compose (Recomendado para desarrollo)

```bash
# Opción 1: Usando el script interactivo
./deploy-docker.sh

# Opción 2: Usando Make
make up

# Ver estado
make ps

# Ver logs
make logs

# Verificar salud
make health
```

## 3. Despliegue con Kubernetes (Para producción)

```bash
# Verificar conexión al cluster
kubectl cluster-info

# Desplegar
./deploy-k8s.sh

# Ver estado
make k8s-status

# Port-forward para acceso local
kubectl port-forward -n platform svc/grafana 3000:3000
```

## 4. Acceso a Servicios

### Desarrollo (Jenkins, Jira)
- Jenkins: http://localhost:8080
- Jira: http://localhost:8081

### Monitoreo (Prometheus, Grafana)
- Grafana: http://localhost:3000 (admin/admin)
- Prometheus: http://localhost:9090

### Bases de Datos
- PostgreSQL: localhost:5432 (platform_user/platform_password)
- MongoDB: localhost:27017 (admin/admin_password)

### Mensajería
- Kafka: localhost:9092
- RabbitMQ: localhost:5672
- RabbitMQ Management: http://localhost:15672 (platform_user/platform_password)

### Otros
- Elasticsearch: http://localhost:9200
- Kibana: http://localhost:5601
- Vault: http://localhost:8200 (token: root-token)
- Traefik Dashboard: http://localhost:8888

## 5. Comandos Útiles

```bash
# Iniciar servicios específicos
make up-db           # Solo bases de datos
make up-monitoring   # Solo monitoreo
make up-messaging    # Solo mensajería

# Ver logs específicos
make logs-jenkins
make logs-kafka
make logs-grafana

# Abrir servicios en navegador
make open-grafana
make open-jenkins
make open-kibana

# Testing
make test-kafka
make test-postgres
make test-mongodb

# Backup
make backup

# Limpieza
make clean
make down-volumes   # Elimina volúmenes también
```

## 6. Configuración de Vault

```bash
# Login
export VAULT_ADDR='http://localhost:8200'
export VAULT_TOKEN='root-token'
vault login $VAULT_TOKEN

# Guardar secretos
vault kv put secret/app/db username=myuser password=mypass

# Leer secretos
vault kv get secret/app/db
```

## 7. Configuración de Grafana

1. Acceder a http://localhost:3000
2. Login: admin/admin
3. Prometheus ya está configurado como datasource
4. Importar dashboards:
   - Settings > Data Sources (verificar Prometheus)
   - Create > Import > ID: 1860 (Node Exporter Full)
   - Create > Import > ID: 893 (Docker Dashboard)

## 8. Testing de Kafka

```bash
# Crear topic
make test-kafka

# Producir mensajes (dentro del contenedor)
docker exec -it kafka kafka-console-producer \
  --topic test-topic \
  --bootstrap-server localhost:9092

# Consumir mensajes
docker exec -it kafka kafka-console-consumer \
  --topic test-topic \
  --from-beginning \
  --bootstrap-server localhost:9092
```

## 9. Troubleshooting

### Los servicios no inician
```bash
# Verificar logs
make logs

# Verificar recursos
docker stats

# Reintentar
make down
make up
```

### Puerto en uso
```bash
# Verificar puertos
sudo netstat -tulpn | grep -E '(8080|3000|5432)'

# Cambiar puertos en docker-compose.yml si es necesario
```

### Problemas de memoria
```bash
# Verificar memoria disponible
free -h

# Aumentar memoria de Docker en Docker Desktop
# Settings > Resources > Memory (mínimo 8GB)
```

## 10. Backup y Restauración

```bash
# Backup
make backup

# Los backups se guardan en ./backups/
ls -lh backups/

# Restaurar PostgreSQL
docker exec -i postgresql psql -U platform_user platform_db < backup.sql

# Restaurar MongoDB
docker exec -i mongodb mongorestore --username admin \
  --password admin_password /backup
```

## 11. Producción

Para producción, recuerda:

1. Cambiar TODAS las contraseñas en `.env`
2. Usar Vault para gestionar secretos
3. Habilitar SSL/TLS
4. Configurar backups automáticos
5. Implementar monitoreo de alertas
6. Usar imágenes con versiones específicas (no `latest`)
7. Configurar límites de recursos
8. Implementar network policies en Kubernetes
9. Escanear imágenes por vulnerabilidades
10. Configurar alta disponibilidad para servicios críticos

## 12. Siguiente Pasos

1. Personalizar configuraciones en `config/`
2. Configurar Jenkins pipelines
3. Configurar dashboards de Grafana
4. Configurar alertas en Prometheus
5. Integrar aplicaciones con los servicios
6. Implementar CI/CD completo
7. Configurar backups automáticos
8. Documentar procedimientos específicos del equipo
apiVersion: 1

providers:
  - name: 'Default'
    orgId: 1
    folder: ''
    type: file
    disableDeletion: false
    updateIntervalSeconds: 10
    allowUiUpdates: true
    options:
      path: /etc/grafana/provisioning/dashboards

