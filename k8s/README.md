# Manifiestos de Kubernetes

Este directorio contiene los manifiestos de Kubernetes para desplegar la plataforma completa.

## Archivos incluidos

- `namespace.yaml` - Namespace dedicado para la plataforma
- `postgresql.yaml` - Base de datos PostgreSQL
- `mongodb.yaml` - Base de datos MongoDB
- `kafka.yaml` - Kafka + Zookeeper para mensajería
- `rabbitmq.yaml` - RabbitMQ message broker
- `elasticsearch.yaml` - Elasticsearch para logs
- `hazelcast.yaml` - Cache distribuido
- `jenkins.yaml` - Servidor CI/CD
- `jira.yaml` - Gestión de proyectos
- `vault.yaml` - Gestión de secretos
- `traefik.yaml` - Load balancer / Reverse proxy
- `prometheus.yaml` - Recolección de métricas
- `grafana.yaml` - Visualización de métricas

## Despliegue

### Despliegue completo

```bash
# Crear namespace
kubectl apply -f namespace.yaml

# Desplegar todos los servicios
kubectl apply -f .

# Verificar
kubectl get all -n platform
```

### Despliegue individual

```bash
kubectl apply -f postgresql.yaml
kubectl apply -f mongodb.yaml
# etc...
```

## Acceso a servicios

### Port-forward para acceso local

```bash
# Grafana
kubectl port-forward -n platform svc/grafana 3000:3000

# Prometheus
kubectl port-forward -n platform svc/prometheus 9090:9090

# Jenkins
kubectl port-forward -n platform svc/jenkins 8080:8080

# Vault
kubectl port-forward -n platform svc/vault 8200:8200
```

## Escalado

```bash
# Escalar un deployment
kubectl scale deployment/hazelcast --replicas=3 -n platform

# Escalar un statefulset
kubectl scale statefulset/hazelcast --replicas=3 -n platform
```

## Logs y debugging

```bash
# Ver logs
kubectl logs -n platform deployment/jenkins -f

# Describir un recurso
kubectl describe pod -n platform <pod-name>

# Ejecutar shell en un pod
kubectl exec -it -n platform <pod-name> -- /bin/bash
```

## Limpieza

```bash
# Eliminar todos los recursos
kubectl delete namespace platform
```

## Notas

- Los secretos están en texto plano para desarrollo. En producción, usa Sealed Secrets o external-secrets.
- Los PersistentVolumeClaims requieren un StorageClass configurado en tu cluster.
- Algunos servicios (Jenkins, Jira, Grafana) están configurados como LoadBalancer. Cámbialos a ClusterIP + Ingress según necesites.

