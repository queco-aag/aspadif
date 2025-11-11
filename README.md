# Infrastructure Platform

Complete development and production infrastructure platform with all essential services.

## 🚀 Services Included

- **Keycloak**: Single Sign-On (SSO) and Identity Management (port 8180)
- **Jenkins**: CI/CD automation (port 8081)
- **Jira**: Project management (port 8083)
- **Kafka + Zookeeper**: Distributed messaging (ports 9092-9093, 2181)
- **PostgreSQL**: Relational database (port 5432)
- **MongoDB**: NoSQL database (port 27017)
- **Hazelcast**: Distributed cache (port 5701)
- **RabbitMQ**: Message broker (ports 5672, 15672)
- **Elasticsearch**: Search and analytics (port 9200)
- **Vault**: Secrets management (port 8200)
- **Traefik**: Reverse proxy and load balancer (ports 80, 443, 8080)
- **Prometheus + Grafana**: Monitoring and metrics (ports 9090, 3000)

## 📋 Prerequisites

### For Docker Compose
- Docker 20.10 or higher
- Docker Compose v2.0 or higher
- Minimum 8GB RAM (16GB recommended)
- 50GB disk space

### For Kubernetes
- Kubernetes 1.24 or higher (minikube, k3s, or cloud cluster)
- kubectl configured
- Helm 3 (optional)

## 🐳 Deployment with Docker Compose

### Quick Start
```bash
# Start all services
make up

# View status
make ps

# View logs
make logs

# Stop services
make down
```

## ☸️ Deployment with Kubernetes

```bash
# Deploy
./deploy-k8s.sh

# Verify deployment
kubectl get all -n platform
```

## 🔐 Default Credentials

⚠️ **IMPORTANT**: Change in production

- **Keycloak**: admin / admin123
- **PostgreSQL**: admin / admin123
- **MongoDB**: admin / admin123
- **RabbitMQ**: admin / admin123
- **Grafana**: admin / admin

## 📊 Access URLs

| Service | URL |
|---------|-----|
| **Keycloak (SSO)** | http://localhost:8180 |
| Traefik | http://localhost:8080 |
| Jenkins | http://localhost:8081 |
| Jira | http://localhost:8083 |
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| RabbitMQ | http://localhost:15672 |
| Vault | http://localhost:8200 |
| Elasticsearch | http://localhost:9200 |

## 📚 Documentation

- [SSO_CONFIGURATION.md](SSO_CONFIGURATION.md) - Single Sign-On setup and integration
- [SPORTS_SSO_INTEGRATION.md](SPORTS_SSO_INTEGRATION.md) - Sports Management System SSO integration guide
- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Troubleshooting guide

- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Troubleshooting guide

## 🛠️ Useful Commands

```bash
make help          # View all commands
make health        # Verify health
make backup        # Backup data
```

## 🔒 Production Security

1. Change all passwords
2. Use Vault for secrets
3. Enable TLS/SSL
4. Configure network policies
5. Use specific image versions

## 🔗 Related Repositories

- **Sports Management System**: See separate repository for the sports club management application

## 📄 License

This project is an infrastructure template. Each service has its own license.
