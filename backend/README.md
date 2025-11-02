# Sports Club Management - Backend Services

This directory contains all the microservices for the Sports Club Management System.

## 🏗️ Microservices

### Infrastructure Services
1. **discovery-service** (Port 8761) - Eureka Server for service discovery
2. **config-server** (Port 8888) - Centralized configuration management
3. **api-gateway** (Port 8080) - API Gateway for routing

### Business Services
4. **person-service** (Port 8081) - Person and user role management
5. **sports-service** (Port 8082) - Sports configuration
6. **court-service** (Port 8083) - Court and field management with pricing
7. **club-service** (Port 8084) - Club administration
8. **reservation-service** (Port 8085) - Booking system
9. **course-service** (Port 8086) - Course management
10. **tournament-service** (Port 8087) - Tournament organization
11. **event-service** (Port 8088) - Event management

## 🚀 Getting Started with IntelliJ IDEA

### Prerequisites
- JDK 17 or higher
- Maven 3.8+
- PostgreSQL 14+
- IntelliJ IDEA (Ultimate or Community Edition)

### Setup Steps

1. **Open IntelliJ IDEA**
   - Select `File > Open`
   - Navigate to the `backend` directory
   - Select the `pom.xml` file
   - Choose "Open as Project"

2. **Wait for Maven Import**
   - IntelliJ will automatically detect the parent POM
   - Wait for Maven to download all dependencies
   - This may take several minutes on first run

3. **Configure PostgreSQL**
   ```bash
   # Create databases for each service
   psql -U postgres
   CREATE DATABASE sportsclub_person;
   CREATE DATABASE sportsclub_sports;
   CREATE DATABASE sportsclub_court;
   CREATE DATABASE sportsclub_club;
   CREATE DATABASE sportsclub_reservation;
   CREATE DATABASE sportsclub_course;
   CREATE DATABASE sportsclub_tournament;
   CREATE DATABASE sportsclub_event;
   ```

4. **Start Services in Order**

   **Step 1: Start Infrastructure Services**
   - Right-click on `discovery-service/src/main/java/.../DiscoveryServiceApplication.java`
   - Select `Run 'DiscoveryServiceApplication'`
   - Wait for Eureka to start (check http://localhost:8761)
   
   - Right-click on `config-server/src/main/java/.../ConfigServerApplication.java`
   - Select `Run 'ConfigServerApplication'`
   
   - Right-click on `api-gateway/src/main/java/.../ApiGatewayApplication.java`
   - Select `Run 'ApiGatewayApplication'`

   **Step 2: Start Business Services**
   - Start each business service in any order
   - They will register with Eureka automatically

5. **Verify Services**
   - Open http://localhost:8761 - Eureka Dashboard
   - Open http://localhost:8080/swagger-ui.html - API Gateway Swagger UI

## 📝 Building the Project

### Build All Services
```bash
cd backend
mvn clean install
```

### Build Specific Service
```bash
cd backend/person-service
mvn clean package
```

### Run Tests
```bash
cd backend
mvn test
```

### Skip Tests During Build
```bash
mvn clean install -DskipTests
```

## 🐳 Running with Docker

Each service includes a Dockerfile. Build and run with:

```bash
# Build all services
mvn clean package -DskipTests

# Use docker-compose from parent directory
cd ..
docker-compose -f docker-compose-app.yml up -d
```

## 📊 Service Dependencies

```
api-gateway
    ↓
discovery-service
    ↓
├── person-service
├── sports-service
├── court-service (depends on sports-service)
├── club-service (depends on person-service, sports-service, court-service)
├── reservation-service (depends on court-service, person-service)
├── course-service (depends on sports-service, court-service, person-service)
├── tournament-service (depends on sports-service, person-service)
└── event-service (depends on club-service, person-service)
```

## 🔧 IntelliJ IDEA Tips

### Run Multiple Services
1. Click on `Run > Edit Configurations`
2. Click `+` > Select `Compound`
3. Add all service configurations
4. Click `OK`
5. Run the compound configuration

### Enable Hot Reload
Add this to each service's `application.yml`:
```yaml
spring:
  devtools:
    restart:
      enabled: true
```

And add dependency to each service's `pom.xml`:
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-devtools</artifactId>
    <optional>true</optional>
</dependency>
```

### Database Tool Window
1. Open `View > Tool Windows > Database`
2. Click `+` > Select `Data Source > PostgreSQL`
3. Enter connection details
4. Test connection

### Enable Lombok Support
1. Go to `File > Settings > Plugins`
2. Search for "Lombok"
3. Install and restart IntelliJ
4. Go to `File > Settings > Build, Execution, Deployment > Compiler > Annotation Processors`
5. Enable "Enable annotation processing"

## 📚 API Documentation

Each service exposes Swagger UI at:
- Service direct: `http://localhost:{port}/swagger-ui.html`
- Via API Gateway: `http://localhost:8080/api/{service}/swagger-ui.html`

## 🔐 Security

- JWT-based authentication
- Configure in `application.yml` of each service
- Default token expiration: 24 hours
- Change `jwt.secret` in production!

## 🧪 Testing

### Unit Tests
```bash
mvn test
```

### Integration Tests
```bash
mvn verify
```

### Test Coverage
```bash
mvn clean test jacoco:report
# Reports in target/site/jacoco/index.html
```

## 📦 Package Structure

Each service follows this structure:
```
src/main/java/com/sportsclub/{service}/
├── controller/      # REST controllers
├── service/         # Business logic
├── repository/      # Data access
├── model/          # JPA entities
├── dto/            # Data transfer objects
├── mapper/         # MapStruct mappers
├── config/         # Configuration classes
├── exception/      # Custom exceptions
└── {Service}Application.java
```

## 🐛 Troubleshooting

### Service Won't Start
- Check if port is already in use
- Verify PostgreSQL is running
- Check Eureka is running first
- Review logs in IntelliJ console

### Cannot Connect to Database
- Verify PostgreSQL is running
- Check credentials in `application.yml`
- Ensure database exists
- Check firewall rules

### Service Not Registering with Eureka
- Verify Eureka is running
- Check `eureka.client.service-url.defaultZone` in `application.yml`
- Wait 30 seconds for registration
- Check Eureka dashboard

## 📖 Additional Resources

- [Spring Boot Documentation](https://docs.spring.io/spring-boot/docs/current/reference/htmlsingle/)
- [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)
- [IntelliJ IDEA Documentation](https://www.jetbrains.com/idea/documentation/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

## 🤝 Contributing

1. Create feature branch
2. Make changes
3. Add tests
4. Run `mvn clean install`
5. Create pull request

## 📄 License

Copyright © 2025 Sports Club Management System
