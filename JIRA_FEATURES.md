# Jira Features and User Stories - Sports and Management System

## 📊 Epic Structure

### Epic 1: Person and User Management
**Description**: Manage persons and their roles (customer, clubAdmin, clubEmployee) with authentication

### Epic 2: Sports Management
**Description**: Configure and manage different sports with their characteristics

### Epic 3: Court and Field Management
**Description**: Manage courts/fields with pricing, schedules, and availability

### Epic 4: Club Management
**Description**: Configure and administer sports clubs with their associations

### Epic 5: Reservation System
**Description**: Enable court/field booking and reservation management

### Epic 6: Course Management
**Description**: Organize courses and classes for different sports

### Epic 7: Tournament Management
**Description**: Plan and execute sports tournaments

### Epic 8: Event Management
**Description**: Organize sports and social events

---

## 📝 Detailed User Stories

### Epic 1: Person and User Management

#### Feature: Person Registration
- **STORY-1.1**: As a club admin, I want to register a new person with basic information (name, surnames, email, mobile, gender) so that they can be part of the club system
  - **Acceptance Criteria**:
    - Required fields: first name, surnames, email, mobile, gender
    - Email validation and uniqueness
    - Mobile number validation
    - Success/error messages
  - **Story Points**: 5

- **STORY-1.2**: As a club admin, I want to add optional information to a person (address, DNI, birthdate) so that we have complete profiles
  - **Acceptance Criteria**:
    - Optional fields can be left empty
    - DNI validation (if provided)
    - Birthdate validation and format
    - Age calculation from birthdate
  - **Story Points**: 3

#### Feature: User Role Management
- **STORY-1.3**: As a club admin, I want to assign one or more roles (customer, clubAdmin, clubEmployee) to a person so they can access appropriate features
  - **Acceptance Criteria**:
    - At least one role must be assigned
    - Multiple roles can be assigned to one person
    - Role change audit trail
  - **Story Points**: 5

- **STORY-1.4**: As a user with multiple roles, I want to select which role to use when logging in so I can access role-specific features
  - **Acceptance Criteria**:
    - Login shows available roles if user has multiple
    - User can switch roles without logging out
    - Session maintains selected role
  - **Story Points**: 8

#### Feature: Authentication
- **STORY-1.5**: As a user, I want to authenticate with email and password so I can access the system securely
  - **Acceptance Criteria**:
    - Email and password validation
    - JWT token generation
    - Password encryption
    - Failed login attempts tracking
  - **Story Points**: 8

### Epic 2: Sports Management

#### Feature: Sports Configuration
- **STORY-2.1**: As a club admin, I want to create a new sport with its characteristics (name, team size) so it can be used in the club
  - **Acceptance Criteria**:
    - Unique sport name
    - Team size validation (positive number)
    - Additional characteristics storage
  - **Story Points**: 3

- **STORY-2.2**: As a club admin, I want to view and edit existing sports so I can keep information updated
  - **Acceptance Criteria**:
    - List all sports with pagination
    - Edit sport details
    - Prevent deletion if sport is in use
  - **Story Points**: 3

- **STORY-2.3**: As a club admin, I want to define sport-specific rules and characteristics so each sport is properly configured
  - **Acceptance Criteria**:
    - Custom fields per sport
    - Rules documentation
    - Equipment requirements
  - **Story Points**: 5

### Epic 3: Court and Field Management

#### Feature: Court Registration
- **STORY-3.1**: As a club admin, I want to create courts/fields with their sport type so they can be used for activities
  - **Acceptance Criteria**:
    - Court name and type
    - Associated sport selection
    - Court size and characteristics
  - **Story Points**: 5

- **STORY-3.2**: As a club admin, I want to configure if a court allows divisions so it can be used more efficiently
  - **Acceptance Criteria**:
    - Division configuration (yes/no)
    - Number of divisions if applicable
    - Division naming
  - **Story Points**: 3

#### Feature: Court Availability and Pricing
- **STORY-3.3**: As a club admin, I want to set opening hours for each court by day of week so customers know availability
  - **Acceptance Criteria**:
    - Different hours per day of week
    - Multiple time slots per day
    - Closed days configuration
  - **Story Points**: 5

- **STORY-3.4**: As a club admin, I want to configure pricing by time slots and day of week so we can have flexible pricing
  - **Acceptance Criteria**:
    - Different prices for different time ranges
    - Weekend/weekday pricing
    - Special rates configuration
    - Price history tracking
  - **Story Points**: 8

### Epic 4: Club Management

#### Feature: Club Configuration
- **STORY-4.1**: As a system admin, I want to create a club with legal information (name, commercial name, legal name, CIF, address) so it's properly registered
  - **Acceptance Criteria**:
    - All legal fields required
    - CIF validation
    - Address validation
  - **Story Points**: 5

- **STORY-4.2**: As a club admin, I want to associate sports to my club so members know what sports are available
  - **Acceptance Criteria**:
    - Multiple sports selection
    - Sports can be added/removed
    - Display available sports
  - **Story Points**: 3

- **STORY-4.3**: As a club admin, I want to associate courts to my club so they can be reserved
  - **Acceptance Criteria**:
    - Multiple courts association
    - Court availability display
    - Court-sport validation
  - **Story Points**: 3

#### Feature: Club Staff Management
- **STORY-4.4**: As a club admin, I want to assign club admins and employees so they can manage operations
  - **Acceptance Criteria**:
    - Assign clubAdmin role (at least one required)
    - Assign clubEmployee roles (multiple)
    - Staff permissions management
  - **Story Points**: 5

- **STORY-4.5**: As a club admin, I want to manage club customers so we know who uses our facilities
  - **Acceptance Criteria**:
    - View all customers
    - Add/remove customers
    - Customer statistics
  - **Story Points**: 3

### Epic 5: Reservation System

#### Feature: Court Reservation
- **STORY-5.1**: As a customer, I want to view available courts for a specific date and time so I can book them
  - **Acceptance Criteria**:
    - Date and time picker
    - Show available courts
    - Display pricing
    - Show court characteristics
  - **Story Points**: 8

- **STORY-5.2**: As a customer, I want to reserve a court for a specific time slot so I can use the facility
  - **Acceptance Criteria**:
    - Select court, date, time
    - Duration selection
    - Price calculation
    - Reservation confirmation
  - **Story Points**: 8

- **STORY-5.3**: As a customer, I want to view my reservations so I can manage them
  - **Acceptance Criteria**:
    - List all my reservations
    - Filter by date/status
    - View reservation details
  - **Story Points**: 5

#### Feature: Reservation Management
- **STORY-5.4**: As a club employee, I want to manage all reservations so I can assist customers
  - **Acceptance Criteria**:
    - View all reservations
    - Create reservations on behalf of customers
    - Modify existing reservations
    - Cancel reservations
  - **Story Points**: 8

- **STORY-5.5**: As a club admin, I want to see reservation statistics so I can analyze court usage
  - **Acceptance Criteria**:
    - Usage reports by court
    - Revenue reports
    - Peak hours analysis
  - **Story Points**: 5

### Epic 6: Course Management

#### Feature: Course Creation
- **STORY-6.1**: As a club admin, I want to create courses for different sports so customers can take classes
  - **Acceptance Criteria**:
    - Course name and description
    - Sport selection
    - Instructor assignment
    - Court association
  - **Story Points**: 5

- **STORY-6.2**: As a club admin, I want to set course schedule (start/end date, days, times) so students know when to attend
  - **Acceptance Criteria**:
    - Start and end date
    - Days of week selection
    - Time slots
    - Recurring schedule
  - **Story Points**: 5

#### Feature: Course Enrollment
- **STORY-6.3**: As a customer, I want to enroll in courses so I can take classes
  - **Acceptance Criteria**:
    - View available courses
    - Check course capacity
    - Enroll in course
    - Payment processing
  - **Story Points**: 8

- **STORY-6.4**: As a club employee, I want to manage course enrollments so I can help customers
  - **Acceptance Criteria**:
    - Add/remove students
    - View enrollment list
    - Manage waiting lists
  - **Story Points**: 5

#### Feature: Course Tracking
- **STORY-6.5**: As an instructor, I want to track attendance so I know who attended classes
  - **Acceptance Criteria**:
    - Mark attendance per session
    - View attendance history
    - Attendance reports
  - **Story Points**: 5

### Epic 7: Tournament Management

#### Feature: Tournament Setup
- **STORY-7.1**: As a club admin, I want to create tournaments for different sports so we can organize competitions
  - **Acceptance Criteria**:
    - Tournament name and description
    - Sport selection
    - Tournament type (single elimination, round-robin, etc.)
    - Start date and duration
  - **Story Points**: 8

- **STORY-7.2**: As a club admin, I want to configure tournament rules and format so participants know how it works
  - **Acceptance Criteria**:
    - Match format configuration
    - Scoring rules
    - Advancement rules
    - Prize structure
  - **Story Points**: 5

#### Feature: Tournament Registration
- **STORY-7.3**: As a customer, I want to register for tournaments so I can participate
  - **Acceptance Criteria**:
    - View available tournaments
    - Register individually or as team
    - Check registration requirements
    - Registration fee payment
  - **Story Points**: 8

- **STORY-7.4**: As a club employee, I want to manage tournament registrations so I can organize participants
  - **Acceptance Criteria**:
    - Approve/reject registrations
    - Create brackets/groups
    - Seed participants
  - **Story Points**: 8

#### Feature: Tournament Execution
- **STORY-7.5**: As a club employee, I want to schedule tournament matches so courts and times are assigned
  - **Acceptance Criteria**:
    - Match scheduling
    - Court assignment
    - Conflict detection
    - Schedule publication
  - **Story Points**: 8

- **STORY-7.6**: As a club employee, I want to record match results so tournament standings are updated
  - **Acceptance Criteria**:
    - Enter match scores
    - Validate results
    - Update standings automatically
    - Determine winners
  - **Story Points**: 8

### Epic 8: Event Management

#### Feature: Event Creation
- **STORY-8.1**: As a club admin, I want to create sports or social events so the club community can participate
  - **Acceptance Criteria**:
    - Event name and description
    - Event type (sports/social)
    - Date, time, and location
    - Capacity limits
  - **Story Points**: 5

- **STORY-8.2**: As a club admin, I want to set event requirements and pricing so participants know what to expect
  - **Acceptance Criteria**:
    - Participation requirements
    - Event pricing/fees
    - Equipment needs
    - Skill level requirements
  - **Story Points**: 3

#### Feature: Event Registration
- **STORY-8.3**: As a customer, I want to register for events so I can participate
  - **Acceptance Criteria**:
    - View available events
    - Register for events
    - Payment processing
    - Registration confirmation
  - **Story Points**: 5

- **STORY-8.4**: As a club employee, I want to manage event participants so I can organize events
  - **Acceptance Criteria**:
    - View participant list
    - Add/remove participants
    - Send notifications
    - Manage waiting list
  - **Story Points**: 5

#### Feature: Event Execution
- **STORY-8.5**: As a club employee, I want to track event attendance and feedback so we can improve future events
  - **Acceptance Criteria**:
    - Check-in participants
    - Collect feedback
    - Event reports
    - Photo/document sharing
  - **Story Points**: 5

---

## 🎯 Sprint Planning Recommendation

### Sprint 1 (2 weeks): Foundation
- STORY-1.1, STORY-1.2, STORY-1.3, STORY-1.5
- Set up infrastructure and basic authentication

### Sprint 2 (2 weeks): Core Management
- STORY-2.1, STORY-2.2, STORY-3.1, STORY-4.1
- Basic sports, courts, and club management

### Sprint 3 (2 weeks): Pricing and Availability
- STORY-3.3, STORY-3.4, STORY-4.2, STORY-4.3
- Court pricing and club associations

### Sprint 4 (2 weeks): Reservations
- STORY-5.1, STORY-5.2, STORY-5.3, STORY-5.4
- Complete reservation system

### Sprint 5 (2 weeks): Courses
- STORY-6.1, STORY-6.2, STORY-6.3, STORY-6.4
- Course management and enrollment

### Sprint 6 (2 weeks): Tournaments
- STORY-7.1, STORY-7.2, STORY-7.3, STORY-7.4
- Tournament setup and registration

### Sprint 7 (2 weeks): Tournament Execution
- STORY-7.5, STORY-7.6, STORY-5.5
- Tournament execution and analytics

### Sprint 8 (2 weeks): Events
- STORY-8.1, STORY-8.2, STORY-8.3, STORY-8.4, STORY-8.5
- Complete event management

### Sprint 9 (2 weeks): Advanced Features
- STORY-1.4, STORY-2.3, STORY-3.2, STORY-4.4, STORY-4.5
- Role switching and advanced features

### Sprint 10 (2 weeks): Polish and Testing
- STORY-6.5 and system-wide testing, bug fixes, performance optimization

---

## 📊 Story Points Summary

- **Epic 1 (Person Management)**: 29 points
- **Epic 2 (Sports Management)**: 11 points
- **Epic 3 (Court Management)**: 21 points
- **Epic 4 (Club Management)**: 19 points
- **Epic 5 (Reservation System)**: 34 points
- **Epic 6 (Course Management)**: 28 points
- **Epic 7 (Tournament Management)**: 45 points
- **Epic 8 (Event Management)**: 23 points

**Total**: 210 story points (approximately 10-12 sprints at 20 points/sprint)

---

## 🔄 Import to Jira

To import these stories to Jira:

1. Create the epics first
2. Use Jira's CSV import feature or REST API
3. Link stories to their epics
4. Assign story points
5. Prioritize in backlog
6. Plan sprints based on dependencies

Example CSV format for import available in `jira-import-template.csv`
