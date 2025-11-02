# Sports and Management System (SportsClub)

## 📋 Project Overview

Sports and Management System is a comprehensive platform for managing sports clubs, including person management, court reservations, courses, tournaments, and events.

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

## 📁 Project Structure

```
Common/
├── backend/                           # Java backend services
│   ├── pom.xml                        # Parent POM for all services
│   ├── api-gateway/                   # API Gateway service
│   ├── discovery-service/             # Eureka server
│   ├── config-server/                 # Config server
│   ├── person-service/                # Person management
│   ├── sports-service/                # Sports management
│   ├── court-service/                 # Court management
│   ├── club-service/                  # Club management
│   ├── reservation-service/           # Reservation management
│   ├── course-service/                # Course management
│   ├── tournament-service/            # Tournament management
│   └── event-service/                 # Event management
├── frontend/                          # React frontend
│   └── sportsclub-frontend/           # Main frontend application
├── docker-compose-app.yml             # Docker compose for application
└── SPORTS_MANAGEMENT_SYSTEM.md        # This file
```

## 🚀 Technology Stack

### Backend
- **Java 17**
- **Spring Boot 3.x**
- **Spring Cloud** (Gateway, Config, Eureka)
- **Spring Data JPA**
- **PostgreSQL** (primary database)
- **Kafka** (event streaming)
- **Maven** (build tool)

### Frontend
- **React 18**
- **PrimeReact** (UI components)
- **React Router** (routing)
- **Axios** (HTTP client)
- **npm/yarn** (package manager)

### Infrastructure
- **Docker & Docker Compose**
- **Kubernetes** (production)
- **Traefik** (reverse proxy)
- **Vault** (secrets management)
- **Prometheus + Grafana** (monitoring)

## 👥 Domain Model

### Person Service
- **Person**: name, surnames, email, mobile, gender, address (optional), DNI (optional), birthdate (optional)
- **User**: authentication credentials, linked to Person
- **Role**: customer, clubAdmin, clubEmployee (person can have multiple roles)

### Sports Service
- **Sport**: name, team size, rules, characteristics

### Court Service
- **Court**: name, sport type, allows divisions, opening hours
- **Pricing**: configurable by time slots and day of week

### Club Service
- **Club**: name, commercial name, legal name, CIF, address
- **Associations**: sports, courts, users (admins, employees, customers)

### Reservation Service
- **Reservation**: who, when, duration, court, status

### Course Service
- **Course**: sport, instructor, students (customers), start/end date, schedule, court

### Tournament Service
- **Tournament**: sport, type, participants, matches, rules

### Event Service
- **Event**: type (sports/social), date, location, participants

## 🔧 Development Setup

### Prerequisites
- JDK 17+
- Maven 3.8+
- Node.js 18+
- Docker & Docker Compose
- IntelliJ IDEA (backend)
- Visual Studio Code (frontend)

### Backend Development (IntelliJ IDEA)

1. Open IntelliJ IDEA
2. Import the `backend` folder as a Maven project
3. Wait for Maven to download dependencies
4. Run services in order:
   - config-server
   - discovery-service
   - api-gateway
   - individual microservices

### Frontend Development (VS Code)

1. Open VS Code
2. Navigate to `frontend/sportsclub-frontend`
3. Install dependencies: `npm install`
4. Start dev server: `npm start`

### Full Stack with Docker

```bash
# Start infrastructure services
make up

# Start application services
docker-compose -f docker-compose-app.yml up -d

# View logs
docker-compose -f docker-compose-app.yml logs -f
```

## 📊 Jira User Stories and Features

See [JIRA_FEATURES.md](./JIRA_FEATURES.md) for detailed user stories and features.

## 🔐 Security

- JWT-based authentication
- Role-based access control (RBAC)
- OAuth2 integration ready
- Secrets managed via Vault

## 📚 API Documentation

Each microservice exposes Swagger/OpenAPI documentation at:
- `http://localhost:8080/swagger-ui.html` (via API Gateway)

## 🧪 Testing

```bash
# Backend tests
cd backend
mvn clean test

# Frontend tests
cd frontend/sportsclub-frontend
npm test
```

## 🚢 Deployment

### Docker Compose (Development/Testing)
```bash
docker-compose -f docker-compose-app.yml up -d
```

### Kubernetes (Production)
```bash
kubectl apply -f k8s/app/
```

## 📖 Additional Documentation

- [Backend Setup Guide](./backend/README.md)
- [Frontend Setup Guide](./frontend/README.md)
- [Jira Features and User Stories](./JIRA_FEATURES.md)
- [API Documentation](./API_DOCUMENTATION.md)
- [Architecture Details](./ARCHITECTURE.md)

## 🤝 Contributing

1. Create feature branch from `develop`
2. Make changes following coding standards
3. Add tests for new features
4. Create pull request
5. Wait for code review

## 📝 License

Copyright © 2025 Sports and Management System
