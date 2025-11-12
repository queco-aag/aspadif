# Repository Split Migration Guide

This guide provides step-by-step instructions to split the current monorepo into two separate repositories: **Infrastructure** and **Sports Management System**.

## 📋 Overview

The current repository contains both infrastructure services and the sports management application. This guide will help you split them into:

1. **Infrastructure Repository** - Platform services (Traefik, PostgreSQL, MongoDB, Kafka, etc.)
2. **Sports Management System Repository** - Application microservices and frontend

## 🎯 Prerequisites

Before starting the migration:

- [ ] Backup the current repository
- [ ] Have Git installed
- [ ] Have necessary permissions to create new repositories
- [ ] Understand both systems' architecture (see REPOSITORY_SPLIT_PLAN.md)

## 🚀 Migration Methods

Choose one of the following methods based on your needs:

### Method 1: Automated Scripts (Recommended)

Use the provided scripts for a quick split.

### Method 2: Manual Step-by-Step

Follow detailed manual instructions for more control.

### Method 3: Git Filter-Branch

Preserve Git history (advanced).

---

## Method 1: Automated Scripts (Recommended)

### Step 1: Create Infrastructure Repository

```bash
# Clone the current repository to prepare infrastructure
git clone <current-repo-url> infrastructure
cd infrastructure

# Run the infrastructure preparation script
./scripts/prepare-infrastructure-repo.sh

# Review changes
git status
git diff

# If satisfied, commit and push
git add .
git commit -m "Prepare infrastructure repository"

# Update remote to point to new infrastructure repository
git remote set-url origin <new-infrastructure-repo-url>
git push -u origin main
```

### Step 2: Create Sports Management System Repository

```bash
# From the original repository directory
cd /path/to/original/repo

# Run the sports management preparation script
./scripts/prepare-sportsmanagement-repo.sh

# When prompted, enter the target directory:
# Example: /path/to/sportsmanagement

# Navigate to the new directory
cd /path/to/sportsmanagement

# Review the structure
ls -la

# Initialize git and push
git add .
git commit -m "Initial commit - Sports Management System"
git remote add origin <new-sportsmanagement-repo-url>
git branch -M main
git push -u origin main
```

### Step 3: Verify Both Repositories

**Test Infrastructure Repository:**
```bash
cd infrastructure
make up
make ps
make health
make down
```

**Test Sports Management System Repository:**
```bash
cd sportsmanagement

# First, ensure infrastructure is running
cd ../infrastructure && make up && cd ../sportsmanagement

# Then start the application
make up
make status

# Access the application
# Frontend: http://localhost:3000
# API Gateway: http://localhost:8080
# Eureka: http://localhost:8761
```

---

## Method 2: Manual Step-by-Step

### Step 1: Prepare Infrastructure Repository

1. **Create new repository** on GitHub/GitLab: `infrastructure`

2. **Clone current repository**:
```bash
git clone <current-repo-url> infrastructure
cd infrastructure
```

3. **Remove Sports Management files**:
```bash
rm -rf backend/
rm -rf frontend/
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
```

4. **Update README.md** (see scripts/prepare-infrastructure-repo.sh for content)

5. **Update .gitignore** for infrastructure focus

6. **Commit and push**:
```bash
git add .
git commit -m "Prepare infrastructure repository"
git remote set-url origin <new-infrastructure-repo-url>
git push -u origin main
```

### Step 2: Prepare Sports Management Repository

1. **Create new repository** on GitHub/GitLab: `sportsmanagement`

2. **Clone original repository again** (to preserve files):
```bash
git clone <current-repo-url> original-repo
```

3. **Initialize new sports management repository**:
```bash
mkdir sportsmanagement
cd sportsmanagement
git init
```

4. **Copy application files** from original repository:
```bash
# Copy from the original cloned repository
cp -r ../original-repo/backend .
cp -r ../original-repo/frontend .
cp ../original-repo/docker-compose-app.yml docker-compose.yml
cp ../original-repo/Makefile.sportsclub Makefile
cp ../original-repo/init-databases.sql .
cp ../original-repo/setup-sportsclub.sh .
```

5. **Copy and rename documentation**:
```bash
cp ../original-repo/SPORTS_MANAGEMENT_SYSTEM.md README.md
cp ../original-repo/SPORTSCLUB_INDEX.md INDEX.md
cp ../original-repo/QUICKSTART_SPORTSCLUB.md QUICKSTART.md
cp ../original-repo/JIRA_FEATURES.md .
cp ../original-repo/API_DOCUMENTATION.md .
cp ../original-repo/PROJECT_IMPLEMENTATION_SUMMARY.md .
```

6. **Create infrastructure connection docs** (see scripts/prepare-sportsmanagement-repo.sh)

7. **Create .gitignore** for Java/Node application

8. **Create .env.example**

9. **Commit and push**:
```bash
git add .
git commit -m "Initial commit - Sports Management System"
git remote add origin <new-sportsmanagement-repo-url>
git branch -M main
git push -u origin main
```

---

## Method 3: Git Filter-Branch (Preserve History)

This method preserves Git history but is more complex.

### For Infrastructure Repository

```bash
git clone <current-repo-url> infrastructure
cd infrastructure

# Remove sports management files from history
git filter-branch --force --index-filter \
  'git rm -rf --cached --ignore-unmatch backend/ frontend/ docker-compose-app.yml' \
  --prune-empty --tag-name-filter cat -- --all

# Force push to new repository
git remote set-url origin <new-infrastructure-repo-url>
git push -u origin main --force
```

### For Sports Management Repository

```bash
git clone <current-repo-url> sportsmanagement
cd sportsmanagement

# Keep only sports management files
git filter-branch --force --index-filter \
  'git rm -rf --cached --ignore-unmatch config/ k8s/ \
   docker-compose.yml diagnostico.sh deploy-k8s.sh' \
  --prune-empty --tag-name-filter cat -- --all

# Rename files
git mv docker-compose-app.yml docker-compose.yml
git mv Makefile.sportsclub Makefile

# Force push to new repository
git remote set-url origin <new-sportsmanagement-repo-url>
git push -u origin main --force
```

**Warning**: Filter-branch rewrites history. All collaborators will need to re-clone.

---

## 🔗 Post-Migration Configuration

### Update Infrastructure Repository

1. **Update README.md** to reference sports management repository
2. **Add note** that this is infrastructure only
3. **Create APPLICATIONS.md** listing applications that use this infrastructure

### Update Sports Management Repository

1. **Update README.md** to reference infrastructure repository
2. **Create INFRASTRUCTURE_CONNECTION.md** with connection instructions
3. **Update docker-compose.yml** for infrastructure connectivity:

```yaml
networks:
  sportsclub-network:
    driver: bridge
  infrastructure-network:
    external: true
    name: infrastructure_common-network
```

4. **Update environment variables** to point to infrastructure services

### Update Network Configuration

**Option A: Same Docker Host**
```yaml
# In sports management docker-compose.yml
networks:
  infrastructure-network:
    external: true
    name: infrastructure_common-network
```

**Option B: Different Hosts**
```yaml
# Update service environment variables
environment:
  - POSTGRES_HOST=infrastructure-server.example.com
  - KAFKA_BOOTSTRAP_SERVERS=infrastructure-server.example.com:9092
```

---

## ✅ Validation Checklist

### Infrastructure Repository

Test the infrastructure independently:

```bash
cd infrastructure

# Start all services
make up

# Verify services are running
make ps

# Check health
make health

# Test key services
docker exec -it postgresql psql -U admin -d commondb -c "SELECT version();"
curl http://localhost:9090  # Prometheus
curl http://localhost:3000  # Grafana
curl http://localhost:8080  # Traefik

# Stop services
make down
```

- [ ] All infrastructure services start
- [ ] Traefik dashboard accessible
- [ ] Prometheus collecting metrics
- [ ] Grafana dashboards load
- [ ] PostgreSQL accessible
- [ ] MongoDB accessible
- [ ] Kafka operational
- [ ] Documentation is infrastructure-focused

### Sports Management Repository

Test the application with infrastructure:

```bash
# Start infrastructure first
cd infrastructure
make up

# Start sports management system
cd ../sportsmanagement
make up

# Check services
make status

# Test endpoints
curl http://localhost:8761  # Eureka
curl http://localhost:8080  # API Gateway
open http://localhost:3000  # Frontend
```

- [ ] All microservices build successfully
- [ ] Services register with Eureka
- [ ] Database migrations execute
- [ ] API Gateway routes correctly
- [ ] Frontend loads and connects to backend
- [ ] Documentation is application-focused

---

## 🐛 Troubleshooting

### Issue: Services can't connect to PostgreSQL

**Solution**:
```bash
# Check PostgreSQL is running
docker ps | grep postgres

# Verify network connectivity
docker network ls
docker network inspect infrastructure_common-network

# Test connection
docker exec -it sportsclub-postgres psql -U platform_user -d postgres
```

### Issue: Services not registering with Eureka

**Solution**:
```bash
# Verify discovery-service is running first
docker ps | grep discovery

# Check Eureka environment variable
docker exec <service-name> env | grep EUREKA

# View Eureka dashboard
open http://localhost:8761
```

### Issue: Frontend can't reach backend

**Solution**:
```bash
# Check API Gateway is running
curl http://localhost:8080/actuator/health

# Verify frontend environment
# Check REACT_APP_API_URL in .env file

# Check browser console for CORS errors
```

### Issue: Docker network not found

**Solution**:
```bash
# Create network manually
docker network create infrastructure_common-network

# Or restart infrastructure
cd infrastructure
make down
make up
```

---

## 📚 Additional Resources

- [REPOSITORY_SPLIT_PLAN.md](REPOSITORY_SPLIT_PLAN.md) - Detailed split plan
- [ARCHITECTURE.md](ARCHITECTURE.md) - System architecture
- Infrastructure README - After migration
- Sports Management README - After migration

---

## 🔄 Rollback Plan

If you need to rollback:

1. Keep the original repository as backup
2. Clone original repository to a new location
3. Don't delete original until both new repos are verified
4. Can always re-run migration scripts

---

## 📞 Support

For issues or questions:
1. Check troubleshooting section above
2. Review REPOSITORY_SPLIT_PLAN.md
3. Check individual service logs: `docker logs <service-name>`
4. Contact repository maintainer

---

## ✨ Next Steps After Migration

1. **Update CI/CD pipelines** for both repositories
2. **Update documentation links** in both repos
3. **Configure Docker registries** if using private registries
4. **Set up monitoring** for both systems
5. **Update team access** and permissions
6. **Archive the original repository** with deprecation notice
7. **Update project wikis** and documentation
8. **Notify team members** of the new repository structure

---

## 📝 Maintenance

After the split, maintain both repositories independently:

**Infrastructure Repository**:
- Update infrastructure services versions
- Add new platform services as needed
- Maintain monitoring and security tools

**Sports Management Repository**:
- Develop new features
- Update business logic
- Maintain application-specific code

Both repositories should reference each other in their documentation.
