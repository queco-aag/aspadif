# Single Sign-On (SSO) Configuration

## Overview

The infrastructure platform now includes **Keycloak** as the centralized Single Sign-On (SSO) solution. This provides unified authentication and authorization for all platform services and integrated applications.

## What is Keycloak?

Keycloak is an open-source Identity and Access Management solution that provides:
- Single Sign-On (SSO) / Single Sign-Out
- Identity Brokering and Social Login
- User Federation (LDAP, Active Directory)
- Client Adapters (OpenID Connect, SAML 2.0)
- Admin Console for centralized user management
- Account Management Console for users
- Authorization Services

## Access Information

### Keycloak Admin Console

- **URL (Docker)**: http://localhost:8180
- **URL (Traefik)**: http://keycloak.localhost
- **URL (Kubernetes)**: http://localhost:30180 (NodePort)
- **Admin Username**: `admin`
- **Admin Password**: `admin123`

⚠️ **IMPORTANT**: Change the admin password immediately in production!

### Default Realm

The platform includes a pre-configured realm called **"platform"** with:
- Standard user roles (user, admin, developer, manager)
- Pre-configured clients for platform services
- Security policies and password requirements

## Integrated Services

Keycloak is configured to provide SSO for the following services:

### 1. Jenkins (CI/CD)
- **Client ID**: `jenkins`
- **Redirect URIs**: http://localhost:8081/*, http://jenkins.localhost/*
- **Roles**: developer, admin

### 2. Jira (Project Management)
- **Client ID**: `jira`
- **Redirect URIs**: http://localhost:8083/*, http://jira.localhost/*
- **Roles**: manager, admin, user

### 3. Grafana (Monitoring)
- **Client ID**: `grafana`
- **Redirect URIs**: http://localhost:3000/*, http://grafana.localhost/*
- **Roles**: admin, user

### 4. Sports Management System
- **Client ID**: `sports-management`
- **Redirect URIs**: http://localhost:3001/*, http://sports.localhost/*
- **Roles**: user, admin, manager
- **Description**: External sports club management application

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    KEYCLOAK (SSO Provider)                  │
│                      Port: 8180 (HTTP)                      │
│                                                             │
│  Realms:                                                    │
│  └── platform (Default)                                    │
│      ├── Users & Groups                                    │
│      ├── Roles (user, admin, developer, manager)          │
│      └── Clients (jenkins, jira, grafana, sports-mgmt)    │
└──────────────────┬──────────────────────────────────────────┘
                   │
                   │ OpenID Connect / SAML 2.0
                   │
    ┌──────────────┴──────────────┬──────────────────────────┐
    │                             │                          │
┌───▼────────┐         ┌─────────▼────────┐    ┌───────────▼─────────┐
│  Jenkins   │         │     Jira         │    │     Grafana         │
│  (8081)    │         │     (8083)       │    │     (3000)          │
└────────────┘         └──────────────────┘    └─────────────────────┘
                                 │
                    ┌────────────▼─────────────┐
                    │ Sports Management System │
                    │        (3001)            │
                    └──────────────────────────┘
```

## User Roles and Permissions

### User Role
- Basic access to all platform services
- Read-only access to monitoring dashboards
- Can view project information

### Developer Role
- Full access to Jenkins CI/CD pipelines
- Can create and manage builds
- Access to development tools and logs

### Manager Role
- Full access to Jira project management
- Can create and manage projects
- Team and resource management

### Admin Role
- Full administrative access to all services
- User and role management
- System configuration and maintenance

## Quick Start Guide

### 1. Start Keycloak (Docker Compose)

```bash
# Start all services including Keycloak
make up

# Or start just Keycloak
docker compose up -d keycloak

# Check Keycloak logs
docker compose logs -f keycloak
```

### 2. Access Keycloak Admin Console

1. Open http://localhost:8180 in your browser
2. Click on "Administration Console"
3. Login with username: `admin`, password: `admin123`

### 3. Import Platform Realm (Optional)

The platform realm is automatically configured, but you can manually import it:

1. Go to Admin Console → Realm Settings
2. Click on "Add realm" dropdown
3. Select "Import" and upload `/config/keycloak/platform-realm.json`
4. Click "Create"

### 4. Create Users

1. In Admin Console, select "platform" realm
2. Go to "Users" → "Add user"
3. Fill in user details:
   - Username (required)
   - Email
   - First Name
   - Last Name
4. Save user
5. Go to "Credentials" tab
6. Set a password (uncheck "Temporary" for permanent password)
7. Assign roles in "Role Mappings" tab

### 5. Configure Service Integration

#### Jenkins Integration

For complete step-by-step instructions, see **[JENKINS_KEYCLOAK_INTEGRATION.md](JENKINS_KEYCLOAK_INTEGRATION.md)**.

Quick summary:
1. Install Jenkins OpenID Connect plugin
2. Configure in Jenkins → Manage Jenkins → Configure Global Security
3. Use Keycloak's OpenID Connect endpoint: `http://keycloak:8080/realms/platform`
4. Client ID: `jenkins`
5. Client Secret: `jenkins-client-secret-change-in-production` (get from Keycloak client configuration)


#### Grafana Integration
1. Edit Grafana configuration or environment variables:
   ```yaml
   GF_AUTH_GENERIC_OAUTH_ENABLED: true
   GF_AUTH_GENERIC_OAUTH_NAME: Keycloak
   GF_AUTH_GENERIC_OAUTH_CLIENT_ID: grafana
   GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET: eIQJwhA38KstEHUza0NjFRZ4ri0Jzp9W
   GF_AUTH_GENERIC_OAUTH_SCOPES: openid profile email
   GF_AUTH_GENERIC_OAUTH_AUTH_URL: http://keycloak:8080/realms/platform/protocol/openid-connect/auth
   GF_AUTH_GENERIC_OAUTH_TOKEN_URL: http://keycloak:8080/realms/platform/protocol/openid-connect/token
   GF_AUTH_GENERIC_OAUTH_API_URL: http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo
   GF_AUTH_GENERIC_OAUTH_ALLOW_SIGN_UP: true
   GF_AUTH_GENERIC_OAUTH_ROLE_ATTRIBUTE_PATH: contains(roles[*], 'admin') && 'Admin' || contains(roles[*], 'user') && 'Viewer'
   ```
   
   **Note**: Remove quotes from environment variable values in docker-compose.yml format. The values shown above are correct for YAML format.

2. Restart Grafana

#### Sports Management System Integration

For the sports management system repository, add the following configuration:

**Environment Variables:**
```env
KEYCLOAK_URL=http://localhost:8180
KEYCLOAK_REALM=platform
KEYCLOAK_CLIENT_ID=sports-management
KEYCLOAK_CLIENT_SECRET=<get-from-keycloak>
```

**Example Node.js/Express Integration:**
```javascript
const Keycloak = require('keycloak-connect');
const session = require('express-session');

const keycloak = new Keycloak({
  realm: 'platform',
  'auth-server-url': 'http://localhost:8180',
  'ssl-required': 'external',
  resource: 'sports-management',
  'public-client': false,
  'confidential-port': 0
});

app.use(session({
  secret: 'your-session-secret',
  resave: false,
  saveUninitialized: true
}));

app.use(keycloak.middleware());

// Protected route
app.get('/protected', keycloak.protect(), (req, res) => {
  res.send('This is a protected route');
});
```

**Example Spring Boot Integration:**
```yaml
spring:
  security:
    oauth2:
      client:
        registration:
          keycloak:
            client-id: sports-management
            client-secret: ${KEYCLOAK_CLIENT_SECRET}
            authorization-grant-type: authorization_code
            scope: openid, profile, email
        provider:
          keycloak:
            issuer-uri: http://localhost:8180/realms/platform
            user-name-attribute: preferred_username
```

## Kubernetes Deployment

### Deploy Keycloak

```bash
# Create the namespace first (if not exists)
kubectl apply -f k8s/namespace.yaml

# Deploy PostgreSQL (Keycloak dependency)
kubectl apply -f k8s/postgresql.yaml

# Deploy Keycloak
kubectl apply -f k8s/keycloak.yaml

# Check status
kubectl get pods -n platform -l app=keycloak
kubectl get svc -n platform -l app=keycloak

# Access Keycloak (NodePort)
# http://localhost:30180 or http://<node-ip>:30180
```

### Configure Ingress (Optional)

For production deployments, configure an Ingress resource:

```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: keycloak-ingress
  namespace: platform
  annotations:
    kubernetes.io/ingress.class: nginx
spec:
  rules:
  - host: keycloak.yourdomain.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: keycloak-service
            port:
              number: 8080
  tls:
  - hosts:
    - keycloak.yourdomain.com
    secretName: keycloak-tls
```

## Database Configuration

Keycloak uses PostgreSQL as its database backend. The configuration:

- **Database**: `keycloak` (automatically created)
- **Host**: `postgresql` (Docker) / `postgresql-service` (K8s)
- **Port**: `5432`
- **Username**: `admin`
- **Password**: `admin123`

### Create Keycloak Database (Manual - if needed)

```bash
# Connect to PostgreSQL
docker compose exec postgresql psql -U admin -d postgres

# Create database
CREATE DATABASE keycloak;
\q
```

## Security Best Practices

### 1. Change Default Credentials
```bash
# Access Keycloak admin console
# Go to: Realm Settings → Credentials
# Update admin password immediately
```

### 2. Enable HTTPS
For production, always use HTTPS:
- Configure SSL certificates in Traefik or Kubernetes Ingress
- Update `KC_HOSTNAME_STRICT_HTTPS=true`
- Update all redirect URIs to use HTTPS

### 3. Configure Password Policy
```
Realm Settings → Security Defenses → Password Policy:
- Minimum length: 12 characters
- Require uppercase letters
- Require lowercase letters  
- Require digits
- Require special characters
- Not recently used: 3
- Password expiration: 90 days
```

### 4. Enable Two-Factor Authentication (2FA)
```
Realm Settings → Authentication → Required Actions:
- Enable "Configure OTP"
```

### 5. Configure Brute Force Protection
Already enabled in the realm configuration:
- Max login failures: 5
- Wait time after failure: 15 minutes
- Quick login check: enabled

### 6. Regular Backups
```bash
# Backup Keycloak database
docker compose exec postgresql pg_dump -U admin keycloak > keycloak_backup.sql

# Backup realm configuration
# Export from Admin Console → Realm Settings → Export
```

## Monitoring and Metrics

Keycloak exposes metrics for Prometheus:
- **Metrics URL**: http://localhost:8180/metrics
- Already configured in the Prometheus scraping configuration

### Key Metrics to Monitor:
- `keycloak_logins_total` - Total number of logins
- `keycloak_login_errors_total` - Failed login attempts
- `keycloak_user_registrations_total` - New user registrations
- `keycloak_client_logins_total` - Per-client login statistics

## Troubleshooting

### Keycloak Won't Start

1. **Check PostgreSQL is running**:
   ```bash
   docker compose ps postgresql
   docker compose logs postgresql
   ```

2. **Check Keycloak logs**:
   ```bash
   docker compose logs keycloak
   ```

3. **Verify database connection**:
   ```bash
   docker compose exec postgresql psql -U admin -d keycloak -c "\dt"
   ```

### Cannot Access Admin Console

1. **Verify Keycloak is running**:
   ```bash
   docker compose ps keycloak
   curl http://localhost:8180/health/ready
   ```

2. **Check port mappings**:
   ```bash
   docker compose port keycloak 8080
   ```

3. **Try direct container access**:
   ```bash
   docker compose exec keycloak /opt/keycloak/bin/kcadm.sh config credentials --server http://localhost:8080 --realm master --user admin
   ```

### Service Integration Not Working

1. **Verify redirect URIs** match exactly in Keycloak client configuration
2. **Check client secret** is correctly configured in the service
3. **Verify realm is "platform"** and not "master"
4. **Check service can reach Keycloak** (network connectivity)

### Common Errors

**"Invalid redirect URI"**
- Add the redirect URI in Keycloak client configuration
- Ensure URIs use the correct protocol (http/https)

**"Client not found"**
- Verify client ID is correct
- Check that client is enabled in Keycloak

**"Invalid credentials"**
- Check username/password
- Verify user exists and is enabled
- Check user has required roles

## Advanced Configuration

### LDAP/Active Directory Integration

1. Go to User Federation → Add provider → ldap
2. Configure LDAP connection settings
3. Test connection and authentication
4. Sync users from LDAP

### Social Login (Google, GitHub, etc.)

1. Go to Identity Providers → Add provider
2. Select provider (Google, GitHub, Facebook, etc.)
3. Configure with OAuth credentials from provider
4. Map attributes and roles

### Custom Themes

1. Create theme directory: `/opt/keycloak/themes/custom-theme`
2. Add theme resources (HTML, CSS, images)
3. Configure in Realm Settings → Themes

### Email Configuration

For password reset and email verification:

```
Realm Settings → Email:
- Host: smtp.gmail.com
- Port: 587
- From: noreply@yourdomain.com
- Username: your-email@gmail.com
- Password: your-app-password
- Enable TLS: Yes
```

## API Access

### Get Access Token (Direct Grant)

```bash
curl -X POST http://localhost:8180/realms/platform/protocol/openid-connect/token \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=testuser" \
  -d "password=password123" \
  -d "grant_type=password" \
  -d "client_id=sports-management" \
  -d "client_secret=your-client-secret"
```

### Validate Token

```bash
curl -X POST http://localhost:8180/realms/platform/protocol/openid-connect/token/introspect \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "token=your-access-token" \
  -d "client_id=sports-management" \
  -d "client_secret=your-client-secret"
```

### Get User Info

```bash
curl http://localhost:8180/realms/platform/protocol/openid-connect/userinfo \
  -H "Authorization: Bearer your-access-token"
```

## Resources

- **Keycloak Documentation**: https://www.keycloak.org/documentation
- **OpenID Connect**: https://openid.net/connect/
- **SAML 2.0**: http://docs.oasis-open.org/security/saml/
- **Keycloak REST API**: https://www.keycloak.org/docs-api/latest/rest-api/

## Support

For SSO-related issues:
1. Check Keycloak logs: `docker compose logs keycloak`
2. Review Keycloak admin console for configuration
3. Verify service integration settings
4. Consult TROUBLESHOOTING.md for platform issues

---

**Version**: 1.0.0  
**Last Updated**: 2025-11-11  
**Keycloak Version**: 23.0
