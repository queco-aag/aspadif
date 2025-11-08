#!/bin/bash
# Script to prepare Infrastructure repository
# This removes all Sports Management System files

set -e

echo "🔧 Preparing Infrastructure Repository..."
echo "This will remove all Sports Management System related files"
echo ""

# Confirm action
read -p "Are you sure you want to continue? (yes/no): " confirm
if [ "$confirm" != "yes" ]; then
    echo "Aborted."
    exit 1
fi

# Remove Sports Management System directories
echo "Removing backend microservices..."
rm -rf backend/

echo "Removing frontend..."
rm -rf frontend/

# Remove Sports Management System specific files
echo "Removing Sports Management System specific files..."
rm -f docker-compose-app.yml
rm -f Makefile.sportsclub
rm -f init-databases.sql
rm -f setup-sportsclub.sh
rm -f SPORTS_MANAGEMENT_SYSTEM.md
rm -f SPORTSCLUB_INDEX.md
rm -f QUICKSTART_SPORTSCLUB.md
rm -f JIRA_FEATURES.md
rm -f API_DOCUMENTATION.md
rm -f PROJECT_IMPLEMENTATION_SUMMARY.md

# Update README to be infrastructure-focused
echo "Updating README.md..."
cat > README.md << 'EOF'
# Infrastructure Platform

Complete development and production infrastructure platform with all essential services.

## 🚀 Services Included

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

- **PostgreSQL**: admin / admin123
- **MongoDB**: admin / admin123
- **RabbitMQ**: admin / admin123
- **Grafana**: admin / admin

## 📊 Access URLs

| Service | URL |
|---------|-----|
| Traefik | http://localhost:8080 |
| Jenkins | http://localhost:8081 |
| Jira | http://localhost:8083 |
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| RabbitMQ | http://localhost:15672 |
| Vault | http://localhost:8200 |
| Elasticsearch | http://localhost:9200 |

## 📚 Documentation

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
EOF

echo ""
echo "✅ Infrastructure repository prepared!"
echo ""
echo "Next steps:"
echo "1. Review changes with: git status"
echo "2. Test services with: make up"
echo "3. Commit changes if satisfied"
