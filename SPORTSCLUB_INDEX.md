# Sports Club Management System - Documentation Index

## 🎯 Quick Links

**New to the project? Start here:**
1. [Project Overview](#project-overview)
2. [Quick Start Guide](./QUICKSTART_SPORTSCLUB.md) ⭐
3. [Setup Script](#automated-setup)

**For Developers:**
- [Backend Development](./backend/README.md)
- [Frontend Development](./frontend/sportsclub-frontend/README.md)
- [API Documentation](./API_DOCUMENTATION.md)

**For Project Managers:**
- [Jira User Stories](./JIRA_FEATURES.md)
- [Implementation Summary](./PROJECT_IMPLEMENTATION_SUMMARY.md)

---

## 📚 Documentation Structure

### 🏆 Main Documentation

| Document | Description | Audience |
|----------|-------------|----------|
| **[SPORTS_MANAGEMENT_SYSTEM.md](./SPORTS_MANAGEMENT_SYSTEM.md)** | Complete system overview, architecture, and domain models | All |
| **[PROJECT_IMPLEMENTATION_SUMMARY.md](./PROJECT_IMPLEMENTATION_SUMMARY.md)** | What's been implemented, architecture decisions, next steps | Technical Leads, PMs |
| **[QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md)** | Step-by-step setup guide for both Docker and manual setup | Developers |
| **[API_DOCUMENTATION.md](./API_DOCUMENTATION.md)** | Complete API reference with examples | Developers, Testers |
| **[JIRA_FEATURES.md](./JIRA_FEATURES.md)** | 8 Epics, 45+ User Stories, Sprint Planning | PMs, Product Owners |

### 💻 Development Guides

| Document | Description | Audience |
|----------|-------------|----------|
| **[backend/README.md](./backend/README.md)** | IntelliJ setup, Maven build, testing | Backend Developers |
| **[frontend/sportsclub-frontend/README.md](./frontend/sportsclub-frontend/README.md)** | VSCode setup, React development | Frontend Developers |
| **[frontend/README.md](./frontend/README.md)** | Frontend overview | Frontend Developers |

### 🏗️ Infrastructure Documentation

| Document | Description | Audience |
|----------|-------------|----------|
| **[README.md](./README.md)** | Infrastructure platform + Sports system overview | All |
| **[ARCHITECTURE.md](./ARCHITECTURE.md)** | Infrastructure architecture, components, patterns | DevOps, Architects |
| **[TROUBLESHOOTING.md](./TROUBLESHOOTING.md)** | Common issues and solutions | All Developers |

### 📦 Configuration Files

| File | Description |
|------|-------------|
| **[docker-compose-app.yml](./docker-compose-app.yml)** | Application services configuration |
| **[init-databases.sql](./init-databases.sql)** | Database creation script |
| **[setup-sportsclub.sh](./setup-sportsclub.sh)** | Automated setup script |
| **[.gitignore](./.gitignore)** | Git ignore patterns |

---

## 🎯 Project Overview

### What is Sports Club Management System?

A comprehensive microservices-based platform for managing sports clubs with features for:
- Person and user role management
- Sports, courts, and club configuration
- Reservations, courses, tournaments, and events

### Technology Stack

**Backend:**
- Java 17
- Spring Boot 3.2.0
- Spring Cloud 2023.0.0
- PostgreSQL 14
- Maven 3.8+

**Frontend:**
- React 18
- PrimeReact 10
- React Router 6
- Axios

**Infrastructure:**
- Docker & Docker Compose
- Eureka (Service Discovery)
- Spring Cloud Gateway
- Spring Cloud Config

---

## 🚀 Getting Started

### Automated Setup

Run the setup script for guided installation:

```bash
chmod +x setup-sportsclub.sh
./setup-sportsclub.sh
```

Choose from:
1. Backend only
2. Frontend only
3. Both backend and frontend
4. Full system with Docker

### Manual Setup

See [QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md) for detailed instructions.

---

## 📊 Project Statistics

- **Microservices:** 11 (3 infrastructure + 8 business)
- **User Stories:** 45+
- **Story Points:** 210
- **Estimated Duration:** 10-12 sprints (20-24 weeks)
- **Documentation Files:** 13
- **Code Files:** 55+
- **Lines of Code:** ~10,000+

---

## 🗺️ Service Map

### Infrastructure Services

| Service | Port | Description |
|---------|------|-------------|
| Discovery Service | 8761 | Eureka Server |
| Config Server | 8888 | Centralized Configuration |
| API Gateway | 8080 | API Gateway & Routing |

### Business Services

| Service | Port | Description |
|---------|------|-------------|
| Person Service | 8081 | Person & User Management |
| Sports Service | 8082 | Sports Configuration |
| Court Service | 8083 | Court/Field Management |
| Club Service | 8084 | Club Administration |
| Reservation Service | 8085 | Booking System |
| Course Service | 8086 | Course Management |
| Tournament Service | 8087 | Tournament Organization |
| Event Service | 8088 | Event Management |

### Frontend

| Component | Port | Description |
|-----------|------|-------------|
| React App | 3000 | User Interface |

---

## 📋 Development Workflow

### For Backend Developers

1. Read [backend/README.md](./backend/README.md)
2. Open `backend/pom.xml` in IntelliJ IDEA
3. Start Discovery Service first
4. Start other services
5. Check Eureka at http://localhost:8761

### For Frontend Developers

1. Read [frontend/sportsclub-frontend/README.md](./frontend/sportsclub-frontend/README.md)
2. Install dependencies: `npm install`
3. Start dev server: `npm start`
4. Open http://localhost:3000

### For Full Stack

1. Start infrastructure: `make up`
2. Start backend services
3. Start frontend
4. Begin development from Sprint 1 stories

---

## 🎓 Learning Path

### New to the Stack?

1. **Start Here:**
   - [SPORTS_MANAGEMENT_SYSTEM.md](./SPORTS_MANAGEMENT_SYSTEM.md) - Understand the system
   - [QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md) - Get it running

2. **Backend Development:**
   - [Spring Boot Guides](https://spring.io/guides)
   - [Spring Cloud Documentation](https://spring.io/projects/spring-cloud)
   - [backend/README.md](./backend/README.md)

3. **Frontend Development:**
   - [React Documentation](https://react.dev/)
   - [PrimeReact Components](https://primereact.org/)
   - [frontend/sportsclub-frontend/README.md](./frontend/sportsclub-frontend/README.md)

4. **Architecture:**
   - [Microservices Patterns](https://microservices.io/)
   - [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## 🔍 Finding What You Need

### "How do I set up the project?"
→ [QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md)

### "What are the user stories?"
→ [JIRA_FEATURES.md](./JIRA_FEATURES.md)

### "How do I call the APIs?"
→ [API_DOCUMENTATION.md](./API_DOCUMENTATION.md)

### "How do I configure IntelliJ?"
→ [backend/README.md](./backend/README.md)

### "How do I configure VSCode?"
→ [frontend/sportsclub-frontend/README.md](./frontend/sportsclub-frontend/README.md)

### "What's been implemented?"
→ [PROJECT_IMPLEMENTATION_SUMMARY.md](./PROJECT_IMPLEMENTATION_SUMMARY.md)

### "How is the system architected?"
→ [SPORTS_MANAGEMENT_SYSTEM.md](./SPORTS_MANAGEMENT_SYSTEM.md)

### "I have a problem"
→ [TROUBLESHOOTING.md](./TROUBLESHOOTING.md)

---

## 🎯 Next Steps

### For Project Managers
1. Review [JIRA_FEATURES.md](./JIRA_FEATURES.md)
2. Import user stories to Jira
3. Plan Sprint 1
4. Assign stories to team

### For Developers
1. Run [setup-sportsclub.sh](./setup-sportsclub.sh)
2. Get the system running
3. Pick a user story from Sprint 1
4. Start coding!

### For DevOps
1. Review infrastructure requirements
2. Set up CI/CD pipeline
3. Configure production environment
4. Set up monitoring

---

## 📞 Support

- **Setup Issues:** Check [QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md)
- **Technical Issues:** Check [TROUBLESHOOTING.md](./TROUBLESHOOTING.md)
- **API Questions:** Check [API_DOCUMENTATION.md](./API_DOCUMENTATION.md)
- **Architecture Questions:** Check [SPORTS_MANAGEMENT_SYSTEM.md](./SPORTS_MANAGEMENT_SYSTEM.md)

---

## 🎉 You're Ready!

Everything is set up and documented. Choose your path:

- **Developer?** Start with [QUICKSTART_SPORTSCLUB.md](./QUICKSTART_SPORTSCLUB.md)
- **PM?** Start with [JIRA_FEATURES.md](./JIRA_FEATURES.md)
- **Architect?** Start with [SPORTS_MANAGEMENT_SYSTEM.md](./SPORTS_MANAGEMENT_SYSTEM.md)
- **New to project?** Start with [PROJECT_IMPLEMENTATION_SUMMARY.md](./PROJECT_IMPLEMENTATION_SUMMARY.md)

**Let's build something amazing!** 🚀

---

**Last Updated:** November 2, 2025  
**Project Version:** 1.0.0  
**Status:** ✅ Ready for Development
