#!/bin/bash
# Script to extract Sports Management System to a new repository
# This prepares files for the Sports Management System repository

set -e

echo "🏆 Preparing Sports Management System Repository..."
echo "This will create a clean sports management system structure"
echo ""

# Confirm action
read -p "Enter the target directory for the new repository: " target_dir
if [ -z "$target_dir" ]; then
    echo "No directory specified. Aborted."
    exit 1
fi

# Create target directory
mkdir -p "$target_dir"
cd "$target_dir"

# Initialize git if needed
if [ ! -d ".git" ]; then
    echo "Initializing git repository..."
    git init
fi

# Copy Sports Management System files
echo "Copying Sports Management System files..."

# Copy backend
if [ -d "../backend" ]; then
    cp -r ../backend .
    echo "✓ Backend copied"
fi

# Copy frontend
if [ -d "../frontend" ]; then
    cp -r ../frontend .
    echo "✓ Frontend copied"
fi

# Copy and rename application docker-compose
if [ -f "../docker-compose-app.yml" ]; then
    cp ../docker-compose-app.yml docker-compose.yml
    echo "✓ docker-compose.yml created"
fi

# Copy and rename Makefile
if [ -f "../Makefile.sportsclub" ]; then
    cp ../Makefile.sportsclub Makefile
    echo "✓ Makefile created"
fi

# Copy other application files
[ -f "../init-databases.sql" ] && cp ../init-databases.sql .
[ -f "../setup-sportsclub.sh" ] && cp ../setup-sportsclub.sh .

# Copy and rename documentation
echo "Setting up documentation..."
[ -f "../SPORTS_MANAGEMENT_SYSTEM.md" ] && cp ../SPORTS_MANAGEMENT_SYSTEM.md README.md
[ -f "../SPORTSCLUB_INDEX.md" ] && cp ../SPORTSCLUB_INDEX.md INDEX.md
[ -f "../QUICKSTART_SPORTSCLUB.md" ] && cp ../QUICKSTART_SPORTSCLUB.md QUICKSTART.md
[ -f "../JIRA_FEATURES.md" ] && cp ../JIRA_FEATURES.md .
[ -f "../API_DOCUMENTATION.md" ] && cp ../API_DOCUMENTATION.md .
[ -f "../PROJECT_IMPLEMENTATION_SUMMARY.md" ] && cp ../PROJECT_IMPLEMENTATION_SUMMARY.md .

# Create .gitignore for Sports Management System
echo "Creating .gitignore..."
cat > .gitignore << 'EOF'
# Java / Maven
target/
*.class
*.jar
*.war
*.ear
.mvn/
mvnw
mvnw.cmd

# Node / npm
node_modules/
npm-debug.log*
yarn-debug.log*
yarn-error.log*
build/
dist/
.npm

# IDE
.idea/
.vscode/
*.iml
*.ipr
*.iws
.project
.classpath
.settings/
*.swp
*.swo
*~

# Environment files
.env
.env.local
*.env

# OS
.DS_Store
Thumbs.db

# Logs
logs/
*.log

# Temp files
tmp/
temp/
*.tmp

# Backups
*.bak
EOF

# Create environment example file
echo "Creating .env.example..."
cat > .env.example << 'EOF'
# PostgreSQL Database
POSTGRES_USER=platform_user
POSTGRES_PASSWORD=platform_password
POSTGRES_HOST=postgres
POSTGRES_PORT=5432

# Eureka Service Discovery
EUREKA_SERVER=http://discovery-service:8761/eureka/

# API Gateway
API_GATEWAY_PORT=8080

# Service Ports
PERSON_SERVICE_PORT=8081
SPORTS_SERVICE_PORT=8082
COURT_SERVICE_PORT=8083
CLUB_SERVICE_PORT=8084
RESERVATION_SERVICE_PORT=8085
COURSE_SERVICE_PORT=8086
TOURNAMENT_SERVICE_PORT=8087
EVENT_SERVICE_PORT=8088

# Frontend
FRONTEND_PORT=3000
REACT_APP_API_URL=http://localhost:8080
EOF

# Create infrastructure connection guide
echo "Creating infrastructure connection guide..."
cat > INFRASTRUCTURE_CONNECTION.md << 'EOF'
# Infrastructure Connection Guide

This Sports Management System requires external infrastructure services to run properly.

## Required Infrastructure Services

The application depends on the following external services:

### Essential Services
- **PostgreSQL**: Database for all microservices
- **Kafka**: Event streaming (optional but recommended)
- **Eureka**: Service discovery (included in application)

### Optional Services
- **Hazelcast**: Distributed caching
- **RabbitMQ**: Message broker
- **Vault**: Secrets management
- **Prometheus + Grafana**: Monitoring

## Connection Options

### Option 1: Use Infrastructure Repository (Recommended)

1. Clone the infrastructure repository:
```bash
git clone <infrastructure-repo-url>
cd infrastructure
```

2. Start infrastructure services:
```bash
make up
```

3. Update your application's docker-compose.yml to use external network:
```yaml
networks:
  sportsclub-network:
    driver: bridge
  infrastructure-network:
    external: true
    name: infrastructure_common-network
```

### Option 2: Standalone PostgreSQL

If you only need the database, add to your docker-compose.yml:

```yaml
  postgres:
    image: postgres:14-alpine
    container_name: sportsclub-postgres
    environment:
      - POSTGRES_USER=platform_user
      - POSTGRES_PASSWORD=platform_password
      - POSTGRES_DB=postgres
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
      - ./init-databases.sql:/docker-entrypoint-initdb.d/init-databases.sql
```

### Option 3: External Infrastructure Host

Point to external infrastructure services by updating environment variables:

```bash
export POSTGRES_HOST=infrastructure-server.example.com
export KAFKA_BOOTSTRAP_SERVERS=infrastructure-server.example.com:9092
```

## Network Configuration

### Same Docker Host
Services can communicate using Docker's internal DNS:
- `postgres:5432`
- `kafka:9092`

### Different Hosts
Use external IPs or hostnames:
- `192.168.1.100:5432`
- `infrastructure.example.com:9092`

## Verification

Test connection to infrastructure services:

```bash
# Test PostgreSQL
psql -h localhost -p 5432 -U platform_user -d postgres

# Test Kafka (if available)
kafka-console-consumer --bootstrap-server localhost:9092 --topic test
```

## Troubleshooting

### Cannot connect to PostgreSQL
- Verify PostgreSQL is running: `docker ps | grep postgres`
- Check network connectivity: `docker network inspect <network-name>`
- Verify credentials in environment variables

### Service discovery issues
- Ensure discovery-service (Eureka) starts first
- Check Eureka dashboard: http://localhost:8761
- Verify EUREKA_CLIENT_SERVICEURL_DEFAULTZONE environment variable

### Database initialization fails
- Check init-databases.sql is properly mounted
- Verify PostgreSQL logs: `docker logs sportsclub-postgres`
- Ensure user has proper permissions
EOF

# Create comprehensive README
echo "Creating comprehensive README..."
cat > README.md << 'EOF'
# Sports Management System

A comprehensive microservices-based application for managing sports clubs, including person management, court reservations, courses, tournaments, and events.

## 🏗️ Architecture

The system follows a microservices architecture with the following components:

### Backend Microservices (Java/Spring Boot)

1. **person-service** - Person and user role management
2. **sports-service** - Sports configuration and management
3. **court-service** - Court and field management with pricing
4. **club-service** - Club configuration and administration
5. **reservation-service** - Court/field booking system
6. **course-service** - Course and class management
7. **tournament-service** - Tournament organization and execution
8. **event-service** - Event management (sports and social)

### Infrastructure Services

9. **api-gateway** - API Gateway (Spring Cloud Gateway)
10. **discovery-service** - Service Discovery (Eureka Server)
11. **config-server** - Centralized Configuration (Spring Cloud Config)

### Frontend

12. **sportsclub-frontend** - React + PrimeReact UI

## 🚀 Technology Stack

### Backend
- **Java 17**
- **Spring Boot 3.x**
- **Spring Cloud** (Gateway, Config, Eureka)
- **Spring Data JPA**
- **PostgreSQL** (primary database)
- **Maven** (build tool)

### Frontend
- **React 18**
- **PrimeReact** (UI components)
- **React Router** (routing)
- **Axios** (HTTP client)

### Infrastructure
- **Docker & Docker Compose**
- **PostgreSQL** (database)

## 📋 Prerequisites

- JDK 17+
- Maven 3.8+
- Node.js 18+
- Docker & Docker Compose
- PostgreSQL 14+ (or use external infrastructure)

## 🚀 Quick Start

### 1. Set Up Infrastructure

You need PostgreSQL and optionally other infrastructure services. See [INFRASTRUCTURE_CONNECTION.md](INFRASTRUCTURE_CONNECTION.md) for options.

**Recommended**: Use the separate Infrastructure repository.

### 2. Start the Application

```bash
# Build all services
make build

# Start with Docker Compose
make up

# View logs
make logs

# Check status
make status
```

### 3. Access the Application

- **Frontend**: http://localhost:3000
- **API Gateway**: http://localhost:8080
- **Eureka Dashboard**: http://localhost:8761
- **Swagger UI**: http://localhost:8080/swagger-ui.html

## 🔧 Development Setup

### Backend Development (IntelliJ IDEA)

1. Import the `backend` folder as a Maven project
2. Wait for Maven to download dependencies
3. Run services in order:
   - config-server
   - discovery-service
   - api-gateway
   - business services

### Frontend Development (VS Code)

```bash
cd frontend/sportsclub-frontend
npm install
npm start
```

## 📊 Features

See [JIRA_FEATURES.md](JIRA_FEATURES.md) for detailed user stories and features.

### Core Features
- Person and user management with multiple roles
- Sports, courts, and club configuration
- Court reservations with pricing
- Course management with instructors and students
- Tournament organization and execution
- Event management (sports and social)

## 🧪 Testing

```bash
# Backend tests
make test-backend

# Frontend tests
make test-frontend

# All tests
make test
```

## 📚 Documentation

- [INDEX.md](INDEX.md) - Documentation index
- [QUICKSTART.md](QUICKSTART.md) - Quick start guide
- [JIRA_FEATURES.md](JIRA_FEATURES.md) - Features and user stories
- [API_DOCUMENTATION.md](API_DOCUMENTATION.md) - API documentation
- [INFRASTRUCTURE_CONNECTION.md](INFRASTRUCTURE_CONNECTION.md) - Infrastructure setup guide

## 🔐 Security

- JWT-based authentication
- Role-based access control (RBAC)
- Roles: customer, clubAdmin, clubEmployee

## 🐳 Docker Deployment

```bash
# Build and start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

## 🔗 Related Repositories

- **Infrastructure Platform**: See separate repository for infrastructure services (PostgreSQL, Kafka, Vault, monitoring, etc.)

## 🤝 Contributing

1. Create feature branch from `develop`
2. Make changes following coding standards
3. Add tests for new features
4. Create pull request

## 📝 License

Copyright © 2025 Sports Management System
EOF

echo ""
echo "✅ Sports Management System repository structure created in: $target_dir"
echo ""
echo "Next steps:"
echo "1. cd $target_dir"
echo "2. Review files and make any necessary adjustments"
echo "3. git add ."
echo "4. git commit -m 'Initial commit - Sports Management System'"
echo "5. git remote add origin <your-repo-url>"
echo "6. git push -u origin main"
