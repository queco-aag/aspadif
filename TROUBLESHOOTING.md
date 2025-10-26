# Troubleshooting Guide

## Índice
1. [Problemas Comunes](#problemas-comunes)
2. [Docker Compose](#docker-compose)
3. [Kubernetes](#kubernetes)
4. [Servicios Específicos](#servicios-específicos)
5. [Rendimiento](#rendimiento)
6. [Networking](#networking)
7. [Datos y Persistencia](#datos-y-persistencia)

---

## Problemas Comunes

### Los servicios no inician

**Síntomas**: Contenedores se reinician constantemente o no inician

**Soluciones**:
```bash
# 1. Verificar logs
docker-compose logs [servicio]

# 2. Verificar recursos disponibles
docker stats
free -h
df -h

# 3. Verificar puertos
sudo netstat -tulpn | grep -E '(8080|3000|5432|27017)'

# 4. Limpiar y reintentar
docker-compose down -v
docker system prune -f
docker-compose up -d
```

### Memoria insuficiente

**Síntomas**: OOMKilled, servicios lentos, crashes

**Soluciones**:
```bash
# 1. Verificar memoria
free -h

# 2. Aumentar memoria de Docker Desktop
# Settings > Resources > Memory (mínimo 8GB, recomendado 16GB)

# 3. Iniciar solo servicios necesarios
make up-db
make up-monitoring

# 4. Reducir réplicas en producción
# Editar docker-compose.yml o k8s manifests
```

### Puerto ya en uso

**Síntomas**: Error "address already in use"

**Soluciones**:
```bash
# 1. Identificar el proceso
sudo lsof -i :8080
sudo netstat -tulpn | grep 8080

# 2. Detener el proceso
sudo kill -9 [PID]

# 3. Cambiar puerto en docker-compose.yml
# ports:
#   - "8081:8080"  # usa 8081 en lugar de 8080
```

---

## Docker Compose

### Contenedor no encuentra otro servicio

**Síntomas**: Connection refused, DNS errors

**Soluciones**:
```bash
# 1. Verificar que están en la misma red
docker network ls
docker network inspect platform-network

# 2. Usar nombre del servicio (no localhost)
# ✗ localhost:5432
# ✓ postgresql:5432

# 3. Verificar que el servicio está corriendo
docker-compose ps

# 4. Reiniciar la red
docker-compose down
docker-compose up -d
```

### Volúmenes con permisos incorrectos

**Síntomas**: Permission denied al escribir datos

**Soluciones**:
```bash
# 1. Verificar propietario
docker-compose exec [servicio] ls -la /data

# 2. Cambiar permisos
docker-compose exec [servicio] chown -R user:group /data

# 3. Usar volúmenes nombrados (recomendado)
# volumes:
#   - postgres_data:/var/lib/postgresql/data
```

### Logs muy grandes

**Síntomas**: Disco lleno, logs ocupan mucho espacio

**Soluciones**:
```bash
# 1. Limpiar logs
docker system prune -a

# 2. Configurar rotación de logs
# docker-compose.yml:
# logging:
#   driver: "json-file"
#   options:
#     max-size: "10m"
#     max-file: "3"

# 3. Ver tamaño de logs
du -sh /var/lib/docker/containers/*/*-json.log
```

---

## Kubernetes

### Pods en estado Pending

**Síntomas**: Pod no se programa en ningún nodo

**Soluciones**:
```bash
# 1. Describir el pod
kubectl describe pod [pod-name] -n platform

# 2. Verificar recursos del cluster
kubectl top nodes

# 3. Verificar PVC
kubectl get pvc -n platform

# 4. Verificar events
kubectl get events -n platform --sort-by='.lastTimestamp'
```

### Pods en CrashLoopBackOff

**Síntomas**: Pod se reinicia constantemente

**Soluciones**:
```bash
# 1. Ver logs
kubectl logs -n platform [pod-name] --previous

# 2. Describir pod
kubectl describe pod -n platform [pod-name]

# 3. Verificar liveness/readiness probes
# Pueden estar configurados incorrectamente

# 4. Verificar recursos
kubectl top pod -n platform
```

### ImagePullBackOff

**Síntomas**: No puede descargar la imagen

**Soluciones**:
```bash
# 1. Verificar nombre de la imagen
kubectl describe pod -n platform [pod-name]

# 2. Verificar credenciales de registry
kubectl get secrets -n platform

# 3. Pull manual para probar
docker pull [imagen]

# 4. Verificar network connectivity
kubectl run test --image=busybox -it --rm -- wget google.com
```

### Servicios no accesibles

**Síntomas**: No se puede acceder al servicio

**Soluciones**:
```bash
# 1. Verificar servicio
kubectl get svc -n platform
kubectl describe svc [servicio] -n platform

# 2. Verificar endpoints
kubectl get endpoints -n platform

# 3. Port-forward para testing
kubectl port-forward -n platform svc/[servicio] 8080:8080

# 4. Verificar NetworkPolicies
kubectl get networkpolicies -n platform
```

---

## Servicios Específicos

### Jenkins

**No puedo obtener la contraseña inicial**
```bash
# Docker
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword

# Kubernetes
kubectl exec -n platform deployment/jenkins -- cat /var/jenkins_home/secrets/initialAdminPassword
```

**Plugins no se instalan**
```bash
# Verificar conectividad a internet
docker exec jenkins curl -I https://updates.jenkins.io

# Limpiar caché de plugins
docker exec jenkins rm -rf /var/jenkins_home/plugins/*.tmp
docker-compose restart jenkins
```

### PostgreSQL

**No puedo conectar**
```bash
# Verificar que está corriendo
docker-compose ps postgresql

# Test de conexión
docker exec -it postgresql psql -U platform_user -d platform_db

# Verificar logs
docker-compose logs postgresql

# Test desde host
psql -h localhost -U platform_user -d platform_db
```

**Base de datos corrupta**
```bash
# Verificar integridad
docker exec postgresql pg_checksums -D /var/lib/postgresql/data

# Restaurar desde backup
docker exec -i postgresql psql -U platform_user platform_db < backup.sql

# Reiniciar en single-user mode si es necesario
docker-compose stop postgresql
docker run --rm -v postgres_data:/var/lib/postgresql/data postgres:15-alpine \
  postgres --single -D /var/lib/postgresql/data
```

### MongoDB

**Authentication failed**
```bash
# Verificar credenciales
docker exec -it mongodb mongosh --username admin --password admin_password

# Recrear usuario admin
docker exec -it mongodb mongosh
> use admin
> db.createUser({user:"admin", pwd:"newpassword", roles:["root"]})

# Verificar authSource
mongodb://admin:password@localhost:27017/?authSource=admin
```

**Replica set no funciona**
```bash
# Inicializar replica set
docker exec -it mongodb mongosh --eval "rs.initiate()"

# Verificar estado
docker exec -it mongodb mongosh --eval "rs.status()"
```

### Kafka

**No puedo conectar a Kafka**
```bash
# Verificar Zookeeper
docker exec zookeeper zookeeper-shell localhost:2181 ls /brokers/ids

# Verificar brokers
docker exec kafka kafka-broker-api-versions --bootstrap-server localhost:9092

# Verificar listeners
docker exec kafka cat /etc/kafka/server.properties | grep listeners
```

**Topics no se crean**
```bash
# Verificar logs
docker-compose logs kafka

# Crear topic manualmente
docker exec kafka kafka-topics --create \
  --topic test \
  --bootstrap-server localhost:9092 \
  --partitions 3 \
  --replication-factor 1

# Listar topics
docker exec kafka kafka-topics --list --bootstrap-server localhost:9092
```

### Elasticsearch

**Cluster health YELLOW/RED**
```bash
# Verificar estado
curl -X GET "localhost:9200/_cluster/health?pretty"

# Ver índices problemáticos
curl -X GET "localhost:9200/_cat/indices?v&health=yellow"

# Reasignar shards
curl -X POST "localhost:9200/_cluster/reroute?retry_failed"

# Aumentar número de réplicas si es cluster único
curl -X PUT "localhost:9200/_settings" -H 'Content-Type: application/json' -d'
{
  "index.number_of_replicas": 0
}
'
```

**Out of memory**
```bash
# Aumentar heap
# En docker-compose.yml:
# ES_JAVA_OPTS: "-Xms1g -Xmx1g"

# Limpiar índices viejos
curl -X DELETE "localhost:9200/logstash-*-older-than-30-days"

# Configurar ILM
curl -X PUT "localhost:9200/_ilm/policy/cleanup-policy"
```

### Prometheus

**Targets no se descubren**
```bash
# Verificar configuración
docker exec prometheus cat /etc/prometheus/prometheus.yml

# Verificar targets
curl http://localhost:9090/api/v1/targets

# Reload configuración
curl -X POST http://localhost:9090/-/reload

# Verificar logs
docker-compose logs prometheus
```

**Métricas no aparecen**
```bash
# Verificar que el servicio expone métricas
curl http://[servicio]:port/metrics

# Verificar scrape_configs en prometheus.yml

# Verificar firewall/network
docker exec prometheus wget -O- http://[servicio]:port/metrics
```

### Vault

**Vault está sellado (sealed)**
```bash
# En producción, unseal con keys
vault operator unseal [key1]
vault operator unseal [key2]
vault operator unseal [key3]

# En desarrollo (reiniciar)
docker-compose restart vault
```

**Token expirado**
```bash
# Renovar token
vault token renew

# Crear nuevo token
vault token create -policy=default

# Login con método alternativo
vault login -method=userpass username=admin
```

---

## Rendimiento

### Alta latencia

```bash
# 1. Verificar CPU/Memoria
docker stats
kubectl top pods -n platform

# 2. Verificar I/O de disco
iostat -x 1

# 3. Verificar red
iftop
docker exec [container] ping [otro_container]

# 4. Verificar logs para errores
docker-compose logs --tail=100

# 5. Optimizar recursos
# Aumentar CPU/memoria en docker-compose.yml o k8s manifests
```

### Base de datos lenta

```bash
# PostgreSQL
docker exec postgresql psql -U platform_user -d platform_db -c "
  SELECT pid, age(query_start, clock_timestamp()), usename, query 
  FROM pg_stat_activity 
  WHERE query != '<IDLE>' AND query NOT ILIKE '%pg_stat_activity%' 
  ORDER BY query_start desc;
"

# MongoDB
docker exec mongodb mongosh --eval "db.currentOp()"

# Ver locks
docker exec mongodb mongosh --eval "db.currentOp({'$or': [{'waitingForLock': true}, {'locks': {}}]})"
```

---

## Networking

### Servicios no se comunican

```bash
# 1. Verificar red
docker network ls
docker network inspect platform-network

# 2. Test de conectividad
docker-compose exec [servicio1] ping [servicio2]
docker-compose exec [servicio1] nc -zv [servicio2] [puerto]

# 3. Verificar DNS
docker-compose exec [servicio1] nslookup [servicio2]

# 4. Verificar firewall
sudo iptables -L
sudo ufw status
```

### Lentitud en comunicación entre servicios

```bash
# Verificar MTU
docker network inspect platform-network | grep MTU

# Test de bandwidth
docker run --rm --net platform-network networkstatic/iperf3 -s
docker run --rm --net platform-network networkstatic/iperf3 -c [server-ip]
```

---

## Datos y Persistencia

### Volúmenes llenos

```bash
# Ver tamaño de volúmenes
docker system df -v

# Limpiar volúmenes no usados
docker volume prune

# Expandir volumen en Kubernetes
kubectl patch pvc [pvc-name] -n platform -p '{"spec":{"resources":{"requests":{"storage":"50Gi"}}}}'
```

### Backup/Restore falla

```bash
# PostgreSQL
# Backup
docker exec postgresql pg_dump -U platform_user -F c platform_db > backup.dump

# Restore
docker exec -i postgresql pg_restore -U platform_user -d platform_db < backup.dump

# MongoDB
# Backup
docker exec mongodb mongodump --username admin --password admin_password --out /backup
docker cp mongodb:/backup ./backup

# Restore
docker cp ./backup mongodb:/backup
docker exec mongodb mongorestore --username admin --password admin_password /backup
```

---

## Comandos Útiles de Debug

```bash
# Ver todo lo que corre
docker ps -a
kubectl get all -n platform

# Logs en tiempo real
docker-compose logs -f [servicio]
kubectl logs -f -n platform deployment/[servicio]

# Ejecutar shell en contenedor
docker exec -it [container] /bin/bash
kubectl exec -it -n platform [pod] -- /bin/bash

# Ver configuración aplicada
docker inspect [container]
kubectl describe pod -n platform [pod]

# Ver uso de recursos
docker stats
kubectl top nodes
kubectl top pods -n platform

# Ver events
docker events
kubectl get events -n platform --sort-by='.lastTimestamp'

# Network debugging
docker run --rm --net platform-network nicolaka/netshoot
kubectl run netshoot --rm -it --image=nicolaka/netshoot -n platform
```

---

## Contacto y Soporte

Si ninguna de estas soluciones funciona:

1. Recopilar información:
   ```bash
   ./health-check.sh > debug_info.txt
   docker-compose logs > docker_logs.txt
   kubectl get all -n platform > k8s_state.txt
   ```

2. Revisar documentación oficial de cada servicio

3. Buscar en Stack Overflow con el error específico

4. Crear issue en el repositorio del proyecto

5. Consultar con el equipo de infraestructura

