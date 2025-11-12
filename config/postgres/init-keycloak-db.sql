-- Create keycloak database if it doesn't exist
-- This script is automatically executed when PostgreSQL container starts
SELECT 'CREATE DATABASE keycloak'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'keycloak')\gexec
