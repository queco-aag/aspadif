# Arquitectura de la Plataforma

## Diagrama de Componentes

```
┌─────────────────────────────────────────────────────────────────┐
│                        TRAEFIK (Load Balancer)                   │
│                     Ports: 80, 443, 8080                         │
└────────────────┬─────────────────────────────────────────────────┘
                 │
    ┌────────────┴────────────────┬──────────────────────┐
    │                             │                      │
┌───▼──────────────┐  ┌──────────▼────────┐  ┌─────────▼─────────┐
│   AUTENTICACIÓN  │  │    MENSAJERÍA      │  │   MONITOREO       │
├──────────────────┤  ├───────────────────┤  ├───────────────────┤
│ Keycloak  :8180  │  │ Kafka      :9092  │  │ Prometheus :9090  │
│ (SSO Provider)   │  │ RabbitMQ   :5672  │  │ Grafana    :3000  │
└──────┬───────────┘  │ Zookeeper  :2181  │  │ Node Exp   :9100  │
       │              └───────────────────┘  │ cAdvisor   :8082  │
       │                                     └───────────────────┘
       │ (OpenID Connect / SAML 2.0)
       │
┌──────▼───────────┐  ┌───────────────────┐
│   DESARROLLO     │  │   BASES DATOS     │
├──────────────────┤  ├───────────────────┤
│ Jenkins   :8081  │  │ PostgreSQL :5432  │
│ Jira      :8083  │  │ MongoDB    :27017 │
└──────────────────┘  └───────────────────┘
                                │
    ┌────────────┬──────────────┴──────────────────────┐
    │                             │                     │
┌───▼──────────────┐  ┌──────────▼────────┐  ┌────────▼──────────┐
│ BÚSQUEDA/LOG     │  │   SEGURIDAD       │  │   CACHE           │
├──────────────────┤  ├───────────────────┤  ├───────────────────┤
│ Elasticsearch    │  │ Vault      :8200  │  │ Hazelcast  :5701  │
│         :9200    │  │                   │  │                   │
└──────────────────┘  └───────────────────┘  └───────────────────┘
```

## Flujos de Datos

### 0. Autenticación y Autorización (SSO)
```
Usuario → Keycloak → Validación de credenciales
                │
                ├──→ Token JWT → Aplicación
                │
                └──→ Roles/Permisos → Autorización
                            │
                            ├──→ Jenkins (Developer role)
                            ├──→ Jira (Manager role)
                            ├──→ Grafana (Admin role)
                            └──→ Sports Management System (User role)
```

### 1. Pipeline CI/CD
```
Código → Git → Jenkins → Build/Test → Docker Registry → Kubernetes
                   │
                   └──→ Notificaciones → RabbitMQ → Jira
```

### 2. Monitoreo
```
Servicios → Métricas → Prometheus → Grafana → Alertas
              │                       │
              │                       └──→ Dashboards
              └──→ Logs → Elasticsearch → Kibana
```

### 3. Mensajería
```
Aplicación → Kafka/RabbitMQ → Procesamiento → Base de Datos
                                    │
                                    └──→ Cache (Hazelcast)
```

### 4. Gestión de Secretos
```
Aplicación → Vault → Secretos Cifrados
                │
                └──→ PostgreSQL/MongoDB/Kafka Credentials
```

## Tecnologías por Capa

### Capa de Autenticación y Seguridad
- **Keycloak**: Single Sign-On (SSO), Identity and Access Management
- **Vault**: Gestión de secretos y credenciales
- **OpenID Connect**: Protocolo de autenticación
- **SAML 2.0**: Protocolo de autenticación empresarial

### Capa de Presentación
- **Traefik**: Reverse proxy, load balancer, SSL termination
- **Grafana**: Visualización de métricas y logs
- **Jenkins UI**: Interface de CI/CD
- **RabbitMQ Management**: Gestión de colas
- **Keycloak Admin Console**: Gestión de usuarios y roles

### Capa de Aplicación
- **Jenkins**: Automatización CI/CD
- **Jira**: Gestión de proyectos
- **Kafka**: Streaming de eventos
- **RabbitMQ**: Message broker
- **Hazelcast**: Cache distribuido

### Capa de Datos
- **PostgreSQL**: Base de datos relacional (también usada por Keycloak)
- **MongoDB**: Base de datos NoSQL
- **Elasticsearch**: Motor de búsqueda y análisis

### Capa de Observabilidad
- **Prometheus**: Recolección de métricas
- **Grafana**: Visualización
- **Keycloak Metrics**: Métricas de autenticación y SSO
- **Elasticsearch**: Almacenamiento de logs

## Patrones de Diseño Implementados

### 1. Single Sign-On (SSO)
Autenticación centralizada mediante Keycloak:
- Un solo login para todos los servicios
- Gestión centralizada de usuarios y roles
- Tokens JWT para autenticación stateless
- Soporte para protocolos estándar (OpenID Connect, SAML 2.0)

### 2. Service Discovery
Los servicios se descubren automáticamente mediante:
- DNS interno de Docker/Kubernetes
- Traefik service discovery

### 3. Circuit Breaker
Implementable con:
- Traefik retry policies
- Application-level circuit breakers

### 4. Centralized Configuration
- Keycloak para configuración de autenticación
- Vault para secretos
- ConfigMaps en Kubernetes
- Variables de entorno

### 5. Observability
- Métricas: Prometheus (incluye métricas de Keycloak)
- Logs: Elasticsearch
- Tracing: Preparado para Jaeger/Zipkin
- Authentication Audit: Keycloak events y audit logs

### 6. Event-Driven Architecture
- Kafka para eventos
- RabbitMQ para mensajes
- Pub/Sub patterns

## Escalabilidad

### Horizontal Scaling
Servicios que pueden escalar horizontalmente:
- Keycloak (con clustering y shared database)
- Jenkins (workers)
- Kafka (brokers)
- Hazelcast (nodos)
- Elasticsearch (nodos)
- Aplicaciones custom

### Vertical Scaling
Configurar recursos en:
- docker-compose.yml (deploy.resources)
- Kubernetes manifests (resources.limits/requests)

## Alta Disponibilidad

### Componentes Stateless (fácil HA)
- Keycloak (con base de datos compartida)
- Jenkins workers
- Traefik
- Prometheus
- Grafana

### Componentes Stateful (requiere configuración especial)
- Keycloak Database (PostgreSQL con replicación)
- PostgreSQL (streaming replication)
- MongoDB (replica sets)
- Kafka (replication factor > 1)
- Elasticsearch (cluster mode)
- Hazelcast (cluster mode)

## Seguridad

### Niveles de Seguridad

1. **Authentication Level (NEW)**
   - Single Sign-On con Keycloak
   - Autenticación centralizada para todos los servicios
   - Tokens JWT con expiración configurable
   - Multi-factor authentication (MFA) disponible
   - Gestión de sesiones y logout centralizado

2. **Network Level**
   - Network isolation (Docker networks / K8s NetworkPolicies)
   - Traefik como único punto de entrada

3. **Application Level**
   - Integración SSO con Keycloak
   - RBAC gestionado centralmente en Keycloak
   - Roles: user, admin, developer, manager
   - TLS/SSL en producción

4. **Data Level**
   - Secretos en Vault
   - Credenciales de Keycloak en PostgreSQL cifrada
   - Datos cifrados en reposo
   - Backups cifrados

5. **Infrastructure Level**
   - Kubernetes RBAC
   - Pod Security Policies
   - Image scanning
   - Backups cifrados

4. **Infrastructure Level**
   - Kubernetes RBAC
   - Pod Security Policies
   - Image scanning

## Backup Strategy

### Datos Críticos
1. **PostgreSQL**: pg_dump diario
2. **MongoDB**: mongodump diario
3. **Elasticsearch**: snapshots automáticos
4. **Vault**: backup del backend storage
5. **Configuraciones**: Git repository

### Retention
- Diario: 7 días
- Semanal: 4 semanas
- Mensual: 12 meses

## Disaster Recovery

### RTO (Recovery Time Objective)
- Servicios stateless: < 5 minutos
- Bases de datos: < 30 minutos
- Sistema completo: < 2 horas

### RPO (Recovery Point Objective)
- Bases de datos: < 24 horas (backups diarios)
- Configuraciones: < 1 hora (Git)
- Logs: < 15 minutos (streaming)

## Costos Aproximados

### Hardware Requirements (Producción)
- **Mínimo**: 3 nodos x 16GB RAM, 4 CPU, 100GB SSD
- **Recomendado**: 5 nodos x 32GB RAM, 8 CPU, 500GB SSD

### Cloud Costs (estimado mensual)
- **Small**: ~$300-500/mes (development)
- **Medium**: ~$1000-1500/mes (staging)
- **Large**: ~$3000-5000/mes (production)

## Performance Tuning

### PostgreSQL
- Shared buffers: 25% RAM
- Effective cache: 50% RAM
- Connection pooling: PgBouncer

### MongoDB
- WiredTiger cache: 50% RAM
- Índices apropiados
- Sharding para grandes datasets

### Kafka
- Partitions por throughput
- Replication factor: 3
- Compression: lz4/snappy

### Elasticsearch
- Heap: 50% RAM (max 31GB)
- Shards por tamaño (20-50GB)
- Index lifecycle management

## Monitoreo Proactivo

### Métricas Clave
- CPU/Memory por servicio
- Disk I/O y space
- Network throughput
- Application-specific metrics

### Alertas Críticas
- Service down
- High memory/CPU (>80%)
- Disk space low (<20%)
- Failed backups
- Security events

## Roadmap Futuro

### Fase 1 (Actual)
✅ Servicios base desplegados
✅ Monitoreo básico
✅ Backups manuales

### Fase 2 (Próximos 3 meses)
- [ ] Implementar Jaeger/Zipkin (distributed tracing)
- [ ] Automatizar backups
- [ ] Configurar alertas avanzadas
- [ ] SSL/TLS en todos los servicios
- [ ] CI/CD pipeline completo

### Fase 3 (6-12 meses)
- [ ] Multi-region deployment
- [ ] Auto-scaling configurado
- [ ] Disaster recovery automatizado
- [ ] Service mesh (Istio/Linkerd)
- [ ] GitOps con ArgoCD/Flux

