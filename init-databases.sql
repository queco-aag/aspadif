-- Create databases for each microservice
CREATE DATABASE sportsclub_person;
CREATE DATABASE sportsclub_sports;
CREATE DATABASE sportsclub_court;
CREATE DATABASE sportsclub_club;
CREATE DATABASE sportsclub_reservation;
CREATE DATABASE sportsclub_course;
CREATE DATABASE sportsclub_tournament;
CREATE DATABASE sportsclub_event;

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE sportsclub_person TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_sports TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_court TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_club TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_reservation TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_course TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_tournament TO platform_user;
GRANT ALL PRIVILEGES ON DATABASE sportsclub_event TO platform_user;
