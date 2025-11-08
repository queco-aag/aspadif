# Testing the Repository Split

This document provides testing procedures to verify both repositories work correctly after the split.

---

## Pre-Split Testing

Before splitting, verify the current monorepo works:

```bash
# Test infrastructure services
make up
make ps
make health

# Test application services
docker-compose -f docker-compose-app.yml up -d
docker-compose -f docker-compose-app.yml ps

# Verify application works
curl http://localhost:8761  # Eureka
curl http://localhost:8080  # API Gateway
open http://localhost:3000  # Frontend

# Clean up
docker-compose -f docker-compose-app.yml down
make down
```

Expected result: Everything should work in the monorepo before splitting.

---

## Testing Infrastructure Repository

After running `prepare-infrastructure-repo.sh`:

### 1. Verify File Structure

```bash
cd infrastructure

# Should exist
ls -la docker-compose.yml
ls -la Makefile
ls -la config/
ls -la k8s/

# Should NOT exist
ls backend/  # Should fail
ls frontend/  # Should fail
ls docker-compose-app.yml  # Should fail
```

### 2. Test Infrastructure Services

```bash
# Start all infrastructure services
make up

# Wait for services to be ready (30-60 seconds)
sleep 30

# Check all containers are running
docker ps | grep -E "(traefik|prometheus|grafana|postgresql|mongodb|kafka|rabbitmq|elasticsearch|vault|jenkins|jira)"

# Test each service
echo "Testing Traefik..."
curl -f http://localhost:8080 || echo "❌ Traefik failed"

echo "Testing Prometheus..."
curl -f http://localhost:9090 || echo "❌ Prometheus failed"

echo "Testing Grafana..."
curl -f http://localhost:3000 || echo "❌ Grafana failed"

echo "Testing PostgreSQL..."
docker exec infrastructure-postgresql psql -U admin -d commondb -c "SELECT version();" || echo "❌ PostgreSQL failed"

echo "Testing MongoDB..."
docker exec infrastructure-mongodb mongosh --eval "db.version()" || echo "❌ MongoDB failed"

echo "Testing RabbitMQ..."
curl -f http://localhost:15672 || echo "❌ RabbitMQ failed"

echo "Testing Kafka..."
docker exec infrastructure-kafka kafka-topics --list --bootstrap-server localhost:9092 || echo "❌ Kafka failed"

echo "Testing Elasticsearch..."
curl -f http://localhost:9200 || echo "❌ Elasticsearch failed"

echo "Testing Vault..."
curl -f http://localhost:8200/v1/sys/health || echo "❌ Vault failed"
```

### 3. Test Health Checks

```bash
make health
```

### 4. Test Backup

```bash
./backup.sh
# Verify backup files created
ls -la backups/ 2>/dev/null || echo "No backups directory"
```

### 5. Cleanup Test

```bash
# Stop services
make down

# Verify all stopped
docker ps -a | grep infrastructure

# Clean up (optional)
make clean
```

### Expected Results

- ✅ All infrastructure containers start successfully
- ✅ All service health checks pass
- ✅ No application code or containers exist
- ✅ Documentation is infrastructure-focused

---

## Testing Sports Management Repository

After running `prepare-sportsmanagement-repo.sh`:

### 1. Verify File Structure

```bash
cd sportsmanagement

# Should exist
ls -la backend/
ls -la frontend/
ls -la docker-compose.yml  # Renamed from docker-compose-app.yml
ls -la Makefile  # Renamed from Makefile.sportsclub
ls -la init-databases.sql
ls -la README.md  # Should be sports-focused

# Should NOT exist
ls config/  # Should fail (infrastructure config)
ls docker-compose.yml  # (infrastructure version) Should fail
```

### 2. Test Backend Build

```bash
cd backend

# Build all services
mvn clean package -DskipTests

# Verify JARs created
find . -name "*.jar" -type f | grep -v "original"
```

Expected: JAR files for all microservices should be created.

### 3. Test Frontend Build

```bash
cd frontend/sportsclub-frontend

# Install dependencies
npm install

# Build frontend
npm run build

# Verify build output
ls -la build/
```

Expected: Build directory created with production files.

### 4. Test with Infrastructure

**Prerequisites**: Infrastructure repository must be running!

```bash
# In infrastructure repository terminal
cd ../infrastructure
make up
# Wait for infrastructure to be ready

# In sports management repository terminal
cd ../sportsmanagement

# Start application services
docker-compose up -d

# Wait for services to start (60-90 seconds)
sleep 60

# Check services are running
docker-compose ps

# Verify Eureka registration
curl http://localhost:8761/eureka/apps | grep -i "person-service\|sports-service\|court-service"

# Test API Gateway
curl -f http://localhost:8080/actuator/health

# Test individual services through gateway
curl -f http://localhost:8080/person-service/actuator/health
curl -f http://localhost:8080/sports-service/actuator/health

# Test Frontend
open http://localhost:3000
```

### 5. Test Database Connectivity

```bash
# Check databases were created
docker exec infrastructure-postgresql psql -U admin -d postgres -c "\l" | grep sportsclub

# Test connection from service
docker logs sportsclub-person-service | grep -i "database\|postgres"
```

### 6. Test Service Discovery

```bash
# Open Eureka dashboard
open http://localhost:8761

# Verify all services registered:
# - discovery-service
# - config-server
# - api-gateway
# - person-service
# - sports-service
# - court-service
# - club-service
# - reservation-service
# - course-service
# - tournament-service
# - event-service
```

### 7. Integration Test

```bash
# Test full flow through API Gateway

# 1. Create a person
curl -X POST http://localhost:8080/person-service/api/persons \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","email":"test@example.com"}'

# 2. Create a sport
curl -X POST http://localhost:8080/sports-service/api/sports \
  -H "Content-Type: application/json" \
  -d '{"name":"Football","teamSize":11}'

# 3. List persons
curl http://localhost:8080/person-service/api/persons

# 4. List sports
curl http://localhost:8080/sports-service/api/sports
```

### 8. Frontend Test

Open http://localhost:3000 and verify:
- [ ] Page loads without errors
- [ ] Navigation works
- [ ] Can view lists (persons, sports, etc.)
- [ ] Forms are accessible
- [ ] No console errors

### 9. Cleanup Test

```bash
# Stop application
docker-compose down

# Verify stopped
docker ps | grep sportsclub

# Stop infrastructure
cd ../infrastructure
make down
```

### Expected Results

- ✅ All microservices build successfully
- ✅ Frontend builds successfully
- ✅ All services register with Eureka
- ✅ Services can connect to infrastructure (PostgreSQL)
- ✅ API Gateway routes work
- ✅ Frontend loads and works
- ✅ No infrastructure code exists in repository

---

## Integration Testing (Both Repos)

Test that the split repositories work together:

### Setup

```bash
# Terminal 1: Start Infrastructure
cd infrastructure
make up
docker-compose ps

# Terminal 2: Start Application
cd sportsmanagement
docker-compose up -d
docker-compose ps
```

### Test Scenarios

#### Scenario 1: Database Connectivity

```bash
# From application, test database
docker exec sportsclub-person-service sh -c \
  "psql -h infrastructure-postgresql -p 5432 -U admin -d sportsclub_person -c 'SELECT 1;'"
```

Expected: Connection successful.

#### Scenario 2: Service Discovery

```bash
# Check all services registered
curl http://localhost:8761/eureka/apps
```

Expected: All 11 application services visible.

#### Scenario 3: API Gateway Routing

```bash
# Test routing to each service
for service in person sports court club reservation course tournament event; do
  echo "Testing ${service}-service..."
  curl -f http://localhost:8080/${service}-service/actuator/health || echo "❌ Failed"
done
```

Expected: All services respond.

#### Scenario 4: Frontend to Backend

```bash
# Open frontend
open http://localhost:3000

# Check browser console (no errors)
# Navigate through application
# Test CRUD operations
```

Expected: Frontend works normally.

#### Scenario 5: Cross-Service Communication

```bash
# Create entities that span services
# Example: Create person, create club, add person to club

# 1. Create person
PERSON_ID=$(curl -X POST http://localhost:8080/person-service/api/persons \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}' \
  | jq -r '.id')

# 2. Create club
CLUB_ID=$(curl -X POST http://localhost:8080/club-service/api/clubs \
  -H "Content-Type: application/json" \
  -d '{"name":"Sports Club A"}' \
  | jq -r '.id')

# 3. Add person to club
curl -X POST http://localhost:8080/club-service/api/clubs/${CLUB_ID}/members/${PERSON_ID}

# 4. Verify
curl http://localhost:8080/club-service/api/clubs/${CLUB_ID}/members
```

Expected: Cross-service operations work.

---

## Load Testing (Optional)

Test system under load:

```bash
# Install Apache Bench or use alternative
apt-get install apache2-utils

# Test API Gateway
ab -n 1000 -c 10 http://localhost:8080/person-service/api/persons

# Test Frontend
ab -n 100 -c 5 http://localhost:3000/
```

Expected: System handles load without crashes.

---

## Network Testing

Verify network isolation and connectivity:

```bash
# List all networks
docker network ls

# Inspect infrastructure network
docker network inspect infrastructure_common-network

# Inspect application network
docker network inspect sportsmanagement_sportsclub-network

# Verify containers in correct networks
docker inspect sportsclub-person-service | grep NetworkMode
```

Expected: Proper network segmentation.

---

## Rollback Testing

Test ability to rollback:

```bash
# Keep original repository
cd original-repo

# Verify original still works
make up
docker-compose -f docker-compose-app.yml up -d
# Test as before
docker-compose -f docker-compose-app.yml down
make down
```

Expected: Original repository still works.

---

## Test Checklist

### Infrastructure Repository
- [ ] All infrastructure services start
- [ ] Health checks pass
- [ ] No application code exists
- [ ] Documentation is infrastructure-focused
- [ ] Backup scripts work
- [ ] Can be used by external applications

### Sports Management Repository
- [ ] Backend builds successfully
- [ ] Frontend builds successfully
- [ ] All services register with Eureka
- [ ] Can connect to external infrastructure
- [ ] API Gateway routes work
- [ ] Frontend loads and functions
- [ ] No infrastructure code exists
- [ ] Documentation is application-focused

### Integration
- [ ] Both systems start independently
- [ ] Application connects to infrastructure
- [ ] Service discovery works
- [ ] Database connectivity works
- [ ] API calls succeed
- [ ] Frontend to backend communication works
- [ ] Cross-service communication works

### Documentation
- [ ] All READMEs are accurate
- [ ] Migration guides are clear
- [ ] Connection examples work
- [ ] Troubleshooting guides are helpful

---

## Reporting Issues

If tests fail, document:
1. What test failed
2. Error messages
3. Container logs: `docker logs <container-name>`
4. Network inspection: `docker network inspect <network-name>`
5. Service status: `docker ps -a`

Then review:
- MIGRATION_GUIDE.md Troubleshooting section
- EXAMPLE_CONNECTIONS.md for configuration examples
- Individual service logs for specific errors

---

## Success Criteria

The split is successful when:

✅ Infrastructure repository:
- Starts all services independently
- Can be used by any application
- Has no application code
- Documentation is infrastructure-focused

✅ Sports Management repository:
- Builds completely
- Connects to infrastructure
- All features work
- Has no infrastructure code
- Documentation is application-focused

✅ Integration:
- Both systems work together
- Clear separation of concerns
- Independent deployability
- Proper documentation

---

## Performance Benchmarks

Optionally, compare performance before and after split:

```bash
# Before split (monorepo)
time docker-compose up -d
time docker-compose -f docker-compose-app.yml up -d

# After split
time (cd infrastructure && make up)
time (cd sportsmanagement && docker-compose up -d)
```

Expected: Similar or better performance after split.
