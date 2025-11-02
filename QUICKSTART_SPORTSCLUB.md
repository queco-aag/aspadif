# Sports Club Management System - Quick Start Guide

Get the Sports Club Management System up and running in minutes!

## 📋 Prerequisites

- **JDK 17+** - [Download](https://adoptium.net/)
- **Maven 3.8+** - [Download](https://maven.apache.org/download.cgi)
- **Node.js 18+** - [Download](https://nodejs.org/)
- **PostgreSQL 14+** - [Download](https://www.postgresql.org/download/)
- **Docker & Docker Compose** (optional) - [Download](https://www.docker.com/products/docker-desktop)
- **IntelliJ IDEA** - [Download](https://www.jetbrains.com/idea/download/)
- **Visual Studio Code** - [Download](https://code.visualstudio.com/)

## 🚀 Option 1: Quick Start with Docker (Recommended)

### Step 1: Start Infrastructure Services

```bash
cd /path/to/Common
make up
```

This starts:
- PostgreSQL
- Kafka
- MongoDB
- RabbitMQ
- Vault
- Prometheus
- Grafana
- And more...

### Step 2: Build Application Services

```bash
cd backend
mvn clean package -DskipTests
```

### Step 3: Start Application Services

```bash
cd ..
docker-compose -f docker-compose-app.yml up -d
```

### Step 4: Verify Services

- **Eureka Dashboard**: http://localhost:8761
- **API Gateway**: http://localhost:8080
- **Frontend**: http://localhost:3000

All services should register with Eureka within 1-2 minutes.

---

## 🛠️ Option 2: Development Setup (IntelliJ + VSCode)

### Step 1: Setup Database

```bash
# Connect to PostgreSQL
psql -U postgres

# Create databases
CREATE DATABASE sportsclub_person;
CREATE DATABASE sportsclub_sports;
CREATE DATABASE sportsclub_court;
CREATE DATABASE sportsclub_club;
CREATE DATABASE sportsclub_reservation;
CREATE DATABASE sportsclub_course;
CREATE DATABASE sportsclub_tournament;
CREATE DATABASE sportsclub_event;

# Exit psql
\q
```

Or use the init script:
```bash
psql -U postgres -f init-databases.sql
```

### Step 2: Backend Setup (IntelliJ IDEA)

1. **Open IntelliJ IDEA**
   ```
   File > Open > Select: /path/to/Common/backend/pom.xml
   ```

2. **Wait for Maven Import**
   - IntelliJ will download all dependencies
   - This may take 5-10 minutes on first run

3. **Configure Run Configurations**

   Create run configurations in this order:

   **A. Discovery Service**
   - Right-click: `discovery-service/src/main/java/.../DiscoveryServiceApplication.java`
   - Select: `Run 'DiscoveryServiceApplication'`
   - Wait for startup (check http://localhost:8761)

   **B. Config Server**
   - Right-click: `config-server/src/main/java/.../ConfigServerApplication.java`
   - Select: `Run 'ConfigServerApplication'`

   **C. API Gateway**
   - Right-click: `api-gateway/src/main/java/.../ApiGatewayApplication.java`
   - Select: `Run 'ApiGatewayApplication'`

   **D. Business Services** (any order)
   - person-service
   - sports-service
   - court-service
   - club-service
   - reservation-service
   - course-service
   - tournament-service
   - event-service

4. **Create Compound Run Configuration** (Optional but Recommended)
   ```
   Run > Edit Configurations > + > Compound
   Name: "All Services"
   Add all service configurations
   ```

### Step 3: Frontend Setup (VS Code)

1. **Open VS Code**
   ```
   File > Open Folder > Select: /path/to/Common/frontend/sportsclub-frontend
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Start Development Server**
   ```bash
   npm start
   ```

4. **Access Application**
   - Browser will automatically open at http://localhost:3000
   - Or manually navigate to http://localhost:3000

---

## ✅ Verify Installation

### Check Backend Services

1. **Eureka Dashboard**: http://localhost:8761
   - All services should be listed and UP

2. **API Gateway Health**: http://localhost:8080/actuator/health
   - Should return: `{"status":"UP"}`

3. **Swagger UI**: http://localhost:8080/swagger-ui.html
   - API documentation for all services

### Check Frontend

1. **Login Page**: http://localhost:3000/login
2. **Dashboard**: http://localhost:3000/dashboard (after login)

### Default Test Credentials

For development/testing:
- Email: `admin@sportsclub.com`
- Password: `admin123`
- Role: `CLUB_ADMIN`

---

## 🎯 First Steps

### 1. Explore the Dashboard
- Navigate to http://localhost:3000
- Login with test credentials
- View statistics and recent activity

### 2. Create Your First Sport
- Navigate to `Management > Sports`
- Click `New Sport`
- Fill in: Name, Team Size, Rules
- Save

### 3. Add a Court
- Navigate to `Management > Courts`
- Click `New Court`
- Select sport, configure pricing
- Save

### 4. Make a Reservation
- Navigate to `Operations > Reservations`
- Select date and time
- Choose court
- Confirm

---

## 🔧 Common Issues and Solutions

### Issue: Service won't start - Port already in use

**Solution:**
```bash
# Find process using port
lsof -i :8761  # Replace with your port

# Kill process
kill -9 <PID>
```

### Issue: Database connection failed

**Solution:**
1. Check PostgreSQL is running: `pg_isready`
2. Verify credentials in `application.yml`
3. Ensure databases exist:
   ```bash
   psql -U postgres -c "\l"
   ```

### Issue: Service not registering with Eureka

**Solution:**
1. Verify Eureka is running at http://localhost:8761
2. Check service logs for errors
3. Wait 30-60 seconds for registration
4. Verify network connectivity

### Issue: Frontend can't connect to backend

**Solution:**
1. Verify API Gateway is running at http://localhost:8080
2. Check browser console for CORS errors
3. Verify `proxy` in package.json points to correct gateway

### Issue: Maven build fails

**Solution:**
```bash
# Clean and rebuild
cd backend
mvn clean install -DskipTests -U

# If still failing, delete .m2 repository
rm -rf ~/.m2/repository
mvn clean install
```

### Issue: npm install fails

**Solution:**
```bash
cd frontend/sportsclub-frontend
# Clear cache
npm cache clean --force
# Delete node_modules
rm -rf node_modules package-lock.json
# Reinstall
npm install
```

---

## 📊 Service Ports Reference

| Service | Port | URL |
|---------|------|-----|
| Eureka Server | 8761 | http://localhost:8761 |
| Config Server | 8888 | http://localhost:8888 |
| API Gateway | 8080 | http://localhost:8080 |
| Person Service | 8081 | http://localhost:8081 |
| Sports Service | 8082 | http://localhost:8082 |
| Court Service | 8083 | http://localhost:8083 |
| Club Service | 8084 | http://localhost:8084 |
| Reservation Service | 8085 | http://localhost:8085 |
| Course Service | 8086 | http://localhost:8086 |
| Tournament Service | 8087 | http://localhost:8087 |
| Event Service | 8088 | http://localhost:8088 |
| Frontend | 3000 | http://localhost:3000 |
| PostgreSQL | 5432 | localhost:5432 |

---

## 📚 Next Steps

### Development
1. Read [Backend Development Guide](./backend/README.md)
2. Read [Frontend Development Guide](./frontend/sportsclub-frontend/README.md)
3. Review [Jira User Stories](./JIRA_FEATURES.md)
4. Check [Architecture Documentation](./SPORTS_MANAGEMENT_SYSTEM.md)

### Testing
```bash
# Backend tests
cd backend
mvn test

# Frontend tests
cd frontend/sportsclub-frontend
npm test
```

### Building for Production
```bash
# Backend
cd backend
mvn clean package

# Frontend
cd frontend/sportsclub-frontend
npm run build

# Docker images
docker-compose -f docker-compose-app.yml build
```

---

## 🆘 Need Help?

1. **Check Logs**
   - IntelliJ: Console output
   - Docker: `docker-compose -f docker-compose-app.yml logs -f [service-name]`
   - Frontend: Browser DevTools Console

2. **Review Documentation**
   - [Main README](./README.md)
   - [Troubleshooting Guide](./TROUBLESHOOTING.md)
   - [Architecture](./ARCHITECTURE.md)

3. **Common Commands**
   ```bash
   # Check all Docker services
   docker-compose -f docker-compose-app.yml ps
   
   # View logs
   docker-compose -f docker-compose-app.yml logs -f
   
   # Restart a service
   docker-compose -f docker-compose-app.yml restart [service-name]
   
   # Stop all services
   docker-compose -f docker-compose-app.yml down
   ```

---

## 🎉 You're Ready!

Your Sports Club Management System is now running. Start developing features based on the user stories in [JIRA_FEATURES.md](./JIRA_FEATURES.md).

Happy coding! 🚀
