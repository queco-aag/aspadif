# Common Platform - Infrastructure & Sports Management System

> **⚠️ REPOSITORY SPLIT IN PROGRESS**  
> This repository contains two separate systems that should be split into separate repositories.  
> **👉 See [SPLIT_README.md](SPLIT_README.md) for migration guide and instructions.**

This platform currently includes:
1. **Infrastructure Services** - Complete development and production infrastructure
2. **Sports Management System** - Microservices application for managing sports clubs

---

## 🔀 Repository Split Notice

This monorepo is being prepared for splitting into two separate repositories:
- **Infrastructure Repository** - Platform services only
- **Sports Management Repository** - Application code only

**Documentation available:**
- 📖 [SPLIT_README.md](SPLIT_README.md) - Overview and quick start
- 📋 [QUICK_REFERENCE_SPLIT.md](QUICK_REFERENCE_SPLIT.md) - Quick commands
- 📚 [MIGRATION_GUIDE.md](MIGRATION_GUIDE.md) - Complete instructions
- 📝 [REPOSITORY_SPLIT_PLAN.md](REPOSITORY_SPLIT_PLAN.md) - Detailed plan

**Migration scripts:**
- `scripts/prepare-infrastructure-repo.sh` - Prepare infrastructure repository
- `scripts/prepare-sportsmanagement-repo.sh` - Prepare sports management repository

---

## 🏆 Sports Management System (NEW)

A comprehensive microservices-based application for managing sports clubs, including:
- Person and user management with multiple roles
- Sports, courts, and club configuration
- Reservations, courses, tournaments, and events

**Quick Start:**
- [Sports Management Documentation](./SPORTS_MANAGEMENT_SYSTEM.md)
- [Jira Features and User Stories](./JIRA_FEATURES.md)
- [Backend Setup (Java/IntelliJ)](./backend/README.md)
- [Frontend Setup (React/VSCode)](./frontend/sportsclub-frontend/README.md)

**Run the Application:**
```bash
# Start infrastructure services first
make up

# Start application services
docker-compose -f docker-compose-app.yml up -d
```

---

## 🚀 Infrastructure Platform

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
\`\`\`bash
# Inicializar entorno
make init
# Iniciar todos los servicios
make up
# Ver estado
make ps
# Ver logs
make logs
# Detener servicios
make down
\`\`\`
### Inicio selectivo de servicios
\`\`\`bash
# Solo bases de datos
make up-db
# Solo mensajería
make up-messaging
# Solo monitoreo
make up-monitoring
\`\`\`
## ☸️ Despliegue con Kubernetes
\`\`\`bash
# Desplegar
./deploy-k8s.sh
# Verificar despliegue
kubectl get all -n platform
# Acceso a servicios
kubectl port-forward -n platform svc/grafana 3000:3000
\`\`\`
## 🔐 Credenciales por Defecto
⚠️ **IMPORTANTE**: Cambiar en producción
- **PostgreSQL**: platform_user / platform_password
- **MongoDB**: admin / admin_password
- **RabbitMQ**: platform_user / platform_password
- **Grafana**: admin / admin
- **Vault**: Token: root-token (solo desarrollo)
## 📊 URLs de Acceso
| Servicio | URL |
|----------|-----|
| Jenkins | http://localhost:8080 |
| Jira | http://localhost:8081 |
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| Kibana | http://localhost:5601 |
| Traefik | http://localhost:8888 |
| RabbitMQ | http://localhost:15672 |
| Vault | http://localhost:8200 |
## 📚 Documentación
- [QUICKSTART.md](QUICKSTART.md) - Guía de inicio rápido
- [ARCHITECTURE.md](ARCHITECTURE.md) - Arquitectura del sistema
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Solución de problemas
- [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - Resumen del proyecto
## 🛠️ Comandos Útiles
\`\`\`bash
make help          # Ver todos los comandos
make health        # Verificar salud
make backup        # Backup de datos
make test-kafka    # Probar Kafka
make open-grafana  # Abrir Grafana
\`\`\`
## 🔒 Seguridad en Producción
1. Cambiar todas las contraseñas
2. Usar Vault para secretos
3. Habilitar TLS/SSL
4. Configurar network policies
5. Implementar RBAC
6. Usar imágenes con versión específica
7. Escanear vulnerabilidades
## 📄 Licencia
Este proyecto es un template de infraestructura. Cada servicio tiene su propia licencia.
# 🚀 Common Services Platform

Plataforma de servicios comunes con Docker Compose, incluyendo Traefik, Prometheus, Grafana, Hazelcast, y más.

## ⚡ Inicio Rápido

### Levantar todos los servicios:
```bash
sudo make up
```

### Detener todos los servicios:
```bash
sudo make down
```

### Reiniciar todos los servicios (replegar y volver a levantar):
```bash
sudo make restart
```

## 📚 Documentación

- **[INDEX.md](INDEX.md)** - Índice completo de documentación y scripts
- **[QUICKSTART.md](QUICKSTART.md)** - Guía rápida de inicio
- **[RESUMEN_SOLUCION.txt](RESUMEN_SOLUCION.txt)** - Resumen de la solución aplicada
- **[SOLUCION_TRAEFIK.md](SOLUCION_TRAEFIK.md)** - Solución detallada del problema de Traefik

## 🔧 Comandos Disponibles

```bash
make help          # Ver todos los comandos
make up            # Levantar servicios
make down          # Detener servicios
make restart       # Reiniciar servicios
make logs          # Ver logs
make ps            # Listar contenedores
make health        # Health check
```

## 🌐 Servicios Disponibles

| Servicio | URL | Puerto |
|----------|-----|--------|
| Traefik Dashboard | http://localhost:8080 | 8080 |
| Prometheus | http://localhost:9090 | 9090 |
| Grafana | http://localhost:3000 | 3000 |
| RabbitMQ | http://localhost:15672 | 15672 |
| Jenkins | http://localhost:8081 | 8081 |
| Jira | http://localhost:8083 | 8083 |
| Vault | http://localhost:8200 | 8200 |
| Elasticsearch | http://localhost:9200 | 9200 |

## 🛠️ Scripts Útiles

- `./diagnostico.sh` - Diagnóstico completo del sistema
- `./fix-traefik.sh` - Reparar Traefik automáticamente
- `./health-check.sh` - Verificar salud de servicios
- `./verify-config.sh` - Verificar archivos de configuración
- `./backup.sh` - Crear backup de volúmenes

## 🔍 Solución de Problemas

### Si Traefik tiene errores:
```bash
./fix-traefik.sh
```

### Ver diagnóstico completo:
```bash
./diagnostico.sh
```

### Ver logs de un servicio:
```bash
sudo docker logs traefik -f
```

## 📖 Más Información

Consulta **[INDEX.md](INDEX.md)** para la documentación completa.
