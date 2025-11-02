# Sports Club Management System - API Documentation

## 📖 Overview

This document provides an overview of the REST API endpoints for all microservices in the Sports Club Management System.

All services are accessible through the API Gateway at `http://localhost:8080/api/{service}/`

## 🔐 Authentication

All endpoints (except login and registration) require JWT authentication.

**Login Endpoint:**
```
POST /api/persons/auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "password123",
  "role": "CLUB_ADMIN"
}

Response:
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "expiresIn": 86400000,
  "user": {
    "id": 1,
    "email": "user@example.com",
    "role": "CLUB_ADMIN"
  }
}
```

**Using the token:**
```
Authorization: Bearer {token}
```

---

## 👥 Person Service

**Base URL:** `/api/persons`

### Endpoints

#### Get All Persons
```
GET /api/persons
Response: Array of Person objects
```

#### Get Person by ID
```
GET /api/persons/{id}
Response: Person object
```

#### Create Person
```
POST /api/persons
Content-Type: application/json

{
  "firstName": "John",
  "surnames": "Doe Smith",
  "email": "john.doe@example.com",
  "mobile": "+34123456789",
  "gender": "MALE",
  "address": "123 Main St, City",
  "dni": "12345678A",
  "birthdate": "1990-01-15"
}
```

#### Update Person
```
PUT /api/persons/{id}
Content-Type: application/json
Body: Person object
```

#### Delete Person
```
DELETE /api/persons/{id}
```

#### Assign Role
```
POST /api/persons/{id}/roles
Content-Type: application/json

{
  "roleType": "CUSTOMER",
  "username": "johndoe",
  "password": "password123"
}
```

---

## ⚽ Sports Service

**Base URL:** `/api/sports`

### Endpoints

#### Get All Sports
```
GET /api/sports
Response: Array of Sport objects
```

#### Get Sport by ID
```
GET /api/sports/{id}
Response: Sport object
```

#### Create Sport
```
POST /api/sports
Content-Type: application/json

{
  "name": "Tennis",
  "teamSize": 2,
  "description": "Individual or doubles tennis",
  "rules": "Standard ATP rules",
  "equipmentRequired": ["Tennis racket", "Tennis balls", "Proper shoes"]
}
```

#### Update Sport
```
PUT /api/sports/{id}
Content-Type: application/json
Body: Sport object
```

#### Delete Sport
```
DELETE /api/sports/{id}
```

---

## 🏟️ Court Service

**Base URL:** `/api/courts`

### Endpoints

#### Get All Courts
```
GET /api/courts
Response: Array of Court objects
```

#### Get Court by ID
```
GET /api/courts/{id}
Response: Court object
```

#### Create Court
```
POST /api/courts
Content-Type: application/json

{
  "name": "Court 1",
  "sportId": 1,
  "allowDivisions": true,
  "divisions": 2,
  "surfaceType": "Clay"
}
```

#### Get Court Availability
```
GET /api/courts/{id}/availability?date=2025-11-15
Response: Array of available time slots
```

#### Set Court Pricing
```
POST /api/courts/{id}/pricing
Content-Type: application/json

{
  "dayOfWeek": "MONDAY",
  "startTime": "09:00",
  "endTime": "12:00",
  "pricePerHour": 25.00
}
```

---

## 🏢 Club Service

**Base URL:** `/api/clubs`

### Endpoints

#### Get All Clubs
```
GET /api/clubs
Response: Array of Club objects
```

#### Get Club by ID
```
GET /api/clubs/{id}
Response: Club object
```

#### Create Club
```
POST /api/clubs
Content-Type: application/json

{
  "name": "City Sports Club",
  "commercialName": "City Sports",
  "legalName": "City Sports Club S.L.",
  "cif": "B12345678",
  "address": "456 Sports Ave, City"
}
```

#### Associate Sport to Club
```
POST /api/clubs/{clubId}/sports/{sportId}
```

#### Associate Court to Club
```
POST /api/clubs/{clubId}/courts/{courtId}
```

#### Get Club Members
```
GET /api/clubs/{id}/members?role=CUSTOMER
Response: Array of Person objects
```

---

## 📅 Reservation Service

**Base URL:** `/api/reservations`

### Endpoints

#### Get All Reservations
```
GET /api/reservations?date=2025-11-15&status=ACTIVE
Response: Array of Reservation objects
```

#### Get Reservation by ID
```
GET /api/reservations/{id}
Response: Reservation object
```

#### Create Reservation
```
POST /api/reservations
Content-Type: application/json

{
  "courtId": 1,
  "personId": 5,
  "date": "2025-11-15",
  "startTime": "14:00",
  "endTime": "15:30",
  "notes": "Bring own equipment"
}
```

#### Update Reservation
```
PUT /api/reservations/{id}
Content-Type: application/json
Body: Reservation object
```

#### Cancel Reservation
```
DELETE /api/reservations/{id}
or
PUT /api/reservations/{id}/cancel
```

#### Get User Reservations
```
GET /api/reservations/user/{userId}?status=ACTIVE
Response: Array of Reservation objects
```

---

## 📚 Course Service

**Base URL:** `/api/courses`

### Endpoints

#### Get All Courses
```
GET /api/courses?active=true
Response: Array of Course objects
```

#### Get Course by ID
```
GET /api/courses/{id}
Response: Course object
```

#### Create Course
```
POST /api/courses
Content-Type: application/json

{
  "name": "Beginner Tennis Course",
  "sportId": 1,
  "instructorId": 3,
  "courtId": 1,
  "startDate": "2025-12-01",
  "endDate": "2026-02-28",
  "schedule": {
    "daysOfWeek": ["MONDAY", "WEDNESDAY"],
    "startTime": "18:00",
    "endTime": "19:30"
  },
  "maxStudents": 12,
  "price": 200.00
}
```

#### Enroll Student
```
POST /api/courses/{courseId}/students/{studentId}
```

#### Remove Student
```
DELETE /api/courses/{courseId}/students/{studentId}
```

#### Mark Attendance
```
POST /api/courses/{courseId}/attendance
Content-Type: application/json

{
  "date": "2025-12-02",
  "studentIds": [5, 6, 7, 9]
}
```

---

## 🏆 Tournament Service

**Base URL:** `/api/tournaments`

### Endpoints

#### Get All Tournaments
```
GET /api/tournaments?status=UPCOMING
Response: Array of Tournament objects
```

#### Get Tournament by ID
```
GET /api/tournaments/{id}
Response: Tournament object
```

#### Create Tournament
```
POST /api/tournaments
Content-Type: application/json

{
  "name": "Summer Tennis Championship",
  "sportId": 1,
  "type": "SINGLE_ELIMINATION",
  "startDate": "2026-06-15",
  "endDate": "2026-06-18",
  "maxParticipants": 32,
  "registrationDeadline": "2026-06-01",
  "entryFee": 50.00
}
```

#### Register Participant
```
POST /api/tournaments/{tournamentId}/participants
Content-Type: application/json

{
  "personId": 5,
  "teamName": "Optional for team sports"
}
```

#### Create Match
```
POST /api/tournaments/{tournamentId}/matches
Content-Type: application/json

{
  "round": "QUARTERFINAL",
  "participant1Id": 5,
  "participant2Id": 7,
  "courtId": 1,
  "scheduledDate": "2026-06-16",
  "scheduledTime": "10:00"
}
```

#### Record Match Result
```
PUT /api/tournaments/{tournamentId}/matches/{matchId}/result
Content-Type: application/json

{
  "winnerId": 5,
  "score": "6-4, 6-3"
}
```

---

## 🎉 Event Service

**Base URL:** `/api/events`

### Endpoints

#### Get All Events
```
GET /api/events?type=SPORTS&upcoming=true
Response: Array of Event objects
```

#### Get Event by ID
```
GET /api/events/{id}
Response: Event object
```

#### Create Event
```
POST /api/events
Content-Type: application/json

{
  "name": "Summer BBQ Social",
  "type": "SOCIAL",
  "description": "End of season celebration",
  "date": "2026-07-20",
  "startTime": "18:00",
  "endTime": "22:00",
  "location": "Main Club Terrace",
  "maxParticipants": 50,
  "price": 15.00
}
```

#### Register for Event
```
POST /api/events/{eventId}/participants/{personId}
```

#### Cancel Registration
```
DELETE /api/events/{eventId}/participants/{personId}
```

#### Check-in Participant
```
PUT /api/events/{eventId}/participants/{personId}/checkin
```

---

## 📊 Common Responses

### Success Response
```json
{
  "success": true,
  "data": { ... },
  "message": "Operation completed successfully"
}
```

### Error Response
```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": { ... }
  }
}
```

### Pagination
```json
{
  "data": [ ... ],
  "pagination": {
    "page": 1,
    "pageSize": 20,
    "totalPages": 5,
    "totalItems": 97
  }
}
```

---

## 🔍 Query Parameters

Common query parameters across all services:

- `page` - Page number (default: 1)
- `size` - Items per page (default: 20, max: 100)
- `sort` - Sort field (e.g., `name,asc` or `createdAt,desc`)
- `search` - Search term for text fields

---

## 🚦 HTTP Status Codes

- `200 OK` - Request succeeded
- `201 Created` - Resource created successfully
- `204 No Content` - Request succeeded with no response body
- `400 Bad Request` - Invalid request data
- `401 Unauthorized` - Authentication required
- `403 Forbidden` - Insufficient permissions
- `404 Not Found` - Resource not found
- `409 Conflict` - Resource conflict (e.g., duplicate)
- `422 Unprocessable Entity` - Validation error
- `500 Internal Server Error` - Server error

---

## 📚 Additional Resources

- **Swagger UI**: http://localhost:8080/swagger-ui.html
- **OpenAPI Spec**: http://localhost:8080/api-docs
- **Postman Collection**: Available in `docs/postman/` directory

---

## 🔧 Testing

Use the provided Postman collection or cURL:

```bash
# Login
curl -X POST http://localhost:8080/api/persons/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@sportsclub.com","password":"admin123","role":"CLUB_ADMIN"}'

# Get all sports (with token)
curl http://localhost:8080/api/sports \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

---

**Last Updated:** 2025-11-02  
**API Version:** 1.0.0
