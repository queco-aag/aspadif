# Repository Split Plan

## Overview
This document outlines the plan to split the current monorepo into two separate repositories:
1. **Infrastructure Repository** - Platform services and infrastructure
2. **Sports Management System Repository** - Application microservices and frontend

---

## 📦 Infrastructure Repository

### Purpose
Common platform services for development and production infrastructure.

### Contents

#### Root Files
- `.gitignore` (shared sections for Docker/general)
- `README.md` (infrastructure-focused)
- `docker-compose.yml` (infrastructure services)
- `Makefile` (infrastructure commands)
- `.env.example` (infrastructure env vars)

#### Documentation
- `ARCHITECTURE.md` (infrastructure architecture)
- `QUICKSTART.md` (infrastructure quick start)
- `TROUBLESHOOTING.md` (infrastructure troubleshooting)
- `PROJECT_SUMMARY.md` (infrastructure project summary)
- `INDEX.md` (infrastructure documentation index)
- `SOLUCION_TRAEFIK.md`
- `INSTALL_ALIASES.md`

#### Configuration
- `config/` directory
  - `config/traefik/`
  - `config/prometheus/`
  - `config/grafana/`
  - `config/hazelcast/`

#### Kubernetes Manifests
- `k8s/` directory (infrastructure K8s resources)
  - `k8s/namespace.yaml`
  - `k8s/traefik.yaml`
  - `k8s/prometheus.yaml`
  - `k8s/grafana.yaml`
  - `k8s/postgresql.yaml`
  - `k8s/mongodb.yaml`
  - `k8s/rabbitmq.yaml`
  - `k8s/kafka.yaml`
  - `k8s/elasticsearch.yaml`
  - `k8s/hazelcast.yaml`
  - `k8s/vault.yaml`
  - `k8s/jenkins.yaml`
  - `k8s/jira.yaml`

#### Scripts
- `backup.sh`
- `diagnostico.sh`
- `deploy-docker.sh` (infrastructure deployment)
- `deploy-k8s.sh` (infrastructure K8s deployment)
- `fix-traefik.sh`
- `health-check.sh`
- `verify.sh`
- `verify-config.sh`
- `aliases.sh`

#### Services in docker-compose.yml
- Traefik
- Prometheus
- Grafana
- Hazelcast
- PostgreSQL
- MongoDB
- RabbitMQ
- Kafka + Zookeeper
- Elasticsearch
- Vault
- Jenkins
- Jira

---

## 🏆 Sports Management System Repository

### Purpose
Microservices-based application for managing sports clubs.

### Contents

#### Root Files
- `.gitignore` (application-focused, including Java/Node)
- `README.md` (sports management system focused)
- `docker-compose.yml` (rename from docker-compose-app.yml)
- `Makefile` (rename from Makefile.sportsclub)
- `.env.example` (application env vars)
- `init-databases.sql`

#### Documentation
- `SPORTS_MANAGEMENT_SYSTEM.md` → `README.md`
- `SPORTSCLUB_INDEX.md` → `INDEX.md`
- `QUICKSTART_SPORTSCLUB.md` → `QUICKSTART.md`
- `JIRA_FEATURES.md`
- `API_DOCUMENTATION.md`
- `PROJECT_IMPLEMENTATION_SUMMARY.md`
- `ARCHITECTURE.md` (sports system architecture)

#### Backend Services
- `backend/` directory (all microservices)
  - `backend/pom.xml`
  - `backend/README.md`
  - `backend/api-gateway/`
  - `backend/discovery-service/`
  - `backend/config-server/`
  - `backend/person-service/`
  - `backend/sports-service/`
  - `backend/court-service/`
  - `backend/club-service/`
  - `backend/reservation-service/`
  - `backend/course-service/`
  - `backend/tournament-service/`
  - `backend/event-service/`

#### Frontend Application
- `frontend/` directory
  - `frontend/sportsclub-frontend/`
  - `frontend/README.md`

#### Scripts
- `setup-sportsclub.sh`

#### Kubernetes Manifests (if exists)
- Application-specific K8s manifests (create new folder: `k8s/`)

---

## 🔄 Migration Steps

### Step 1: Prepare Infrastructure Repository
1. Clone current repository to new location
2. Remove sports management system files
3. Update README.md to focus on infrastructure
4. Clean up references to sports system in documentation
5. Test infrastructure services independently

### Step 2: Prepare Sports Management System Repository
1. Create new repository
2. Copy sports management system files
3. Rename files appropriately:
   - `docker-compose-app.yml` → `docker-compose.yml`
   - `Makefile.sportsclub` → `Makefile`
   - `SPORTS_MANAGEMENT_SYSTEM.md` → `README.md`
   - `SPORTSCLUB_INDEX.md` → `INDEX.md`
   - `QUICKSTART_SPORTSCLUB.md` → `QUICKSTART.md`
4. Update documentation to reference external infrastructure
5. Add infrastructure connection instructions
6. Test application with external infrastructure

### Step 3: Update Cross-Repository References
1. **In Infrastructure Repo**: Add note about sports management system repository location
2. **In Sports System Repo**: Add infrastructure requirements and connection guide
3. Update docker-compose files to reference external infrastructure services
4. Create network configuration guide for connecting the two

---

## 🔗 Integration After Split

### Network Configuration
The Sports Management System will need to connect to Infrastructure services:

```yaml
# In Sports System docker-compose.yml
networks:
  sportsclub-network:
    driver: bridge
  infrastructure-network:
    external: true
    name: common_common-network
```

### Environment Variables
The Sports System will need to know infrastructure service locations:
- `POSTGRES_HOST=postgresql` (or external IP if on different host)
- `KAFKA_BOOTSTRAP_SERVERS=kafka:9092`
- `EUREKA_SERVER=discovery-service:8761`

### Deployment Options

#### Option 1: Same Host (Docker networks)
- Infrastructure and Sports System on same Docker host
- Use Docker network connections
- Shared network: `common-network`

#### Option 2: Separate Hosts
- Infrastructure on dedicated host
- Sports System on application host
- Use external IPs and proper networking
- Consider VPN or secure connections

#### Option 3: Kubernetes
- Both deployed to same K8s cluster
- Use K8s service discovery
- Separate namespaces: `infrastructure` and `sportsclub`

---

## ✅ Validation Checklist

### Infrastructure Repository
- [ ] All infrastructure services start successfully
- [ ] Traefik routes work
- [ ] Prometheus collects metrics
- [ ] Grafana dashboards load
- [ ] PostgreSQL is accessible
- [ ] MongoDB is accessible
- [ ] Kafka is operational
- [ ] All documentation is infrastructure-focused
- [ ] No sports system code remains

### Sports Management System Repository
- [ ] All microservices build successfully
- [ ] Frontend builds successfully
- [ ] Services can connect to external infrastructure
- [ ] Database migrations work
- [ ] API Gateway routes correctly
- [ ] Eureka discovery works
- [ ] Frontend connects to backend
- [ ] All documentation is application-focused
- [ ] No infrastructure code remains (except connection configs)

---

## 📋 Files to Share/Duplicate

Some files might need to exist in both repositories with modifications:

### Shared Concepts
- `.gitignore` (different focus areas)
- `README.md` (completely different)
- `docker-compose.yml` (different services)
- `Makefile` (different commands)

### Infrastructure Connection Config (Sports System only)
Create new file: `infrastructure-connection.md` with:
- How to connect to infrastructure services
- Required environment variables
- Network configuration
- Service discovery setup

---

## 🚀 Next Steps

1. **Decide on repository hosting**:
   - Same GitHub organization?
   - Repository names: `queco-aag/Infrastructure` and `queco-aag/SportsManagement`

2. **Create the new repository**:
   - Initialize Sports Management System repository
   - Set up proper .gitignore
   - Configure CI/CD pipelines

3. **Execute the split**:
   - Follow migration steps above
   - Test each repository independently
   - Update all documentation

4. **Set up integration**:
   - Configure network connectivity
   - Test end-to-end workflows
   - Document troubleshooting steps

5. **Deprecate monorepo**:
   - Add deprecation notice to README
   - Redirect to new repositories
   - Archive old repository (optional)
