# Sports Management System - SSO Integration Guide

## Overview

This guide provides step-by-step instructions for integrating the Sports Management System with the centralized Keycloak SSO solution in the infrastructure platform.

## Prerequisites

- Infrastructure platform running with Keycloak enabled
- Sports Management System repository cloned
- Basic understanding of OAuth 2.0 / OpenID Connect

## Keycloak Client Configuration

The Sports Management System has a pre-configured client in Keycloak:

- **Client ID**: `sports-management`
- **Protocol**: OpenID Connect
- **Grant Types**: Authorization Code, Refresh Token
- **Redirect URIs**: 
  - http://localhost:3001/*
  - http://sports.localhost/*
  - https://sports.localhost/*

## Integration Steps

### 1. Obtain Client Credentials

1. Access Keycloak Admin Console: http://localhost:8180
2. Login with credentials: `admin` / `admin123`
3. Select the "platform" realm from the dropdown
4. Navigate to Clients → `sports-management`
5. Go to the "Credentials" tab
6. Copy the "Client Secret" value

### 2. Configure Environment Variables

Create or update `.env` file in your Sports Management System repository:

```env
# SSO Configuration
KEYCLOAK_URL=http://localhost:8180
KEYCLOAK_REALM=platform
KEYCLOAK_CLIENT_ID=sports-management
KEYCLOAK_CLIENT_SECRET=<paste-your-client-secret-here>

# Alternative URLs for different environments
# Development
# KEYCLOAK_URL=http://keycloak:8080
# Production
# KEYCLOAK_URL=https://keycloak.yourdomain.com

# Application URLs
APP_URL=http://localhost:3001
APP_PORT=3001

# Session Configuration
SESSION_SECRET=<generate-a-random-string>
SESSION_TIMEOUT=3600
```

### 3. Technology-Specific Integration

#### Option A: Node.js / Express.js

**Install Dependencies:**
```bash
npm install keycloak-connect express-session
```

**Configuration (`src/config/keycloak.js`):**
```javascript
const session = require('express-session');
const Keycloak = require('keycloak-connect');

const memoryStore = new session.MemoryStore();

const keycloakConfig = {
  realm: process.env.KEYCLOAK_REALM || 'platform',
  'auth-server-url': process.env.KEYCLOAK_URL || 'http://localhost:8180',
  'ssl-required': 'external',
  resource: process.env.KEYCLOAK_CLIENT_ID || 'sports-management',
  credentials: {
    secret: process.env.KEYCLOAK_CLIENT_SECRET
  },
  'confidential-port': 0,
  'public-client': false,
  'bearer-only': false,
  'enable-cors': true
};

const keycloak = new Keycloak({ store: memoryStore }, keycloakConfig);

module.exports = { keycloak, memoryStore };
```

**Express App Setup (`src/app.js`):**
```javascript
const express = require('express');
const session = require('express-session');
const { keycloak, memoryStore } = require('./config/keycloak');

const app = express();

// Session middleware
app.use(session({
  secret: process.env.SESSION_SECRET || 'some-secret',
  resave: false,
  saveUninitialized: true,
  store: memoryStore
}));

// Keycloak middleware
app.use(keycloak.middleware({
  logout: '/logout',
  admin: '/'
}));

// Protected routes
app.get('/dashboard', keycloak.protect(), (req, res) => {
  res.json({
    message: 'Welcome to the dashboard',
    user: req.kauth.grant.access_token.content
  });
});

// Role-based protection
app.get('/admin', keycloak.protect('admin'), (req, res) => {
  res.json({ message: 'Admin area' });
});

// Public route
app.get('/', (req, res) => {
  res.send('Sports Management System');
});

module.exports = app;
```

#### Option B: React / Vue.js Frontend

**Install Dependencies:**
```bash
npm install keycloak-js
```

**Keycloak Setup (`src/keycloak.js`):**
```javascript
import Keycloak from 'keycloak-js';

const keycloak = new Keycloak({
  url: process.env.REACT_APP_KEYCLOAK_URL || 'http://localhost:8180',
  realm: process.env.REACT_APP_KEYCLOAK_REALM || 'platform',
  clientId: process.env.REACT_APP_KEYCLOAK_CLIENT_ID || 'sports-management'
});

export default keycloak;
```

**React App Integration (`src/App.js`):**
```javascript
import React, { useEffect, useState } from 'react';
import keycloak from './keycloak';

function App() {
  const [authenticated, setAuthenticated] = useState(false);
  const [user, setUser] = useState(null);

  useEffect(() => {
    keycloak.init({ 
      onLoad: 'login-required',
      checkLoginIframe: false
    }).then(authenticated => {
      setAuthenticated(authenticated);
      if (authenticated) {
        keycloak.loadUserProfile().then(profile => {
          setUser(profile);
        });
      }
    });
  }, []);

  const handleLogout = () => {
    keycloak.logout();
  };

  if (!authenticated) {
    return <div>Authenticating...</div>;
  }

  return (
    <div>
      <h1>Sports Management System</h1>
      <p>Welcome, {user?.firstName} {user?.lastName}!</p>
      <button onClick={handleLogout}>Logout</button>
    </div>
  );
}

export default App;
```

#### Option C: Spring Boot / Java

**Add Dependencies (`pom.xml`):**
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-oauth2-client</artifactId>
</dependency>
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```

**Configuration (`application.yml`):**
```yaml
spring:
  security:
    oauth2:
      client:
        registration:
          keycloak:
            client-id: ${KEYCLOAK_CLIENT_ID:sports-management}
            client-secret: ${KEYCLOAK_CLIENT_SECRET}
            scope: openid, profile, email
            authorization-grant-type: authorization_code
            redirect-uri: "{baseUrl}/login/oauth2/code/{registrationId}"
        provider:
          keycloak:
            issuer-uri: ${KEYCLOAK_URL:http://localhost:8180}/realms/${KEYCLOAK_REALM:platform}
            user-name-attribute: preferred_username

server:
  port: ${APP_PORT:3001}
```

**Security Configuration (`SecurityConfig.java`):**
```java
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(authorize -> authorize
                .requestMatchers("/", "/public/**").permitAll()
                .anyRequest().authenticated()
            )
            .oauth2Login(oauth2 -> oauth2
                .defaultSuccessUrl("/dashboard", true)
            )
            .logout(logout -> logout
                .logoutSuccessUrl("/")
                .invalidateHttpSession(true)
                .clearAuthentication(true)
            );
        
        return http.build();
    }
}
```

**Controller Example:**
```java
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {

    @GetMapping("/user-info")
    public Map<String, Object> getUserInfo(@AuthenticationPrincipal OAuth2User principal) {
        return principal.getAttributes();
    }
}
```

#### Option D: Python / Flask

**Install Dependencies:**
```bash
pip install Flask-OIDC python-keycloak
```

**Configuration (`config.py`):**
```python
import os

KEYCLOAK_CONFIG = {
    'web': {
        'issuer': f"{os.getenv('KEYCLOAK_URL', 'http://localhost:8180')}/realms/{os.getenv('KEYCLOAK_REALM', 'platform')}",
        'auth_uri': f"{os.getenv('KEYCLOAK_URL', 'http://localhost:8180')}/realms/{os.getenv('KEYCLOAK_REALM', 'platform')}/protocol/openid-connect/auth",
        'client_id': os.getenv('KEYCLOAK_CLIENT_ID', 'sports-management'),
        'client_secret': os.getenv('KEYCLOAK_CLIENT_SECRET'),
        'redirect_uris': [
            'http://localhost:3001/*',
            'http://localhost:3001/oidc_callback'
        ],
        'userinfo_uri': f"{os.getenv('KEYCLOAK_URL', 'http://localhost:8180')}/realms/{os.getenv('KEYCLOAK_REALM', 'platform')}/protocol/openid-connect/userinfo",
        'token_uri': f"{os.getenv('KEYCLOAK_URL', 'http://localhost:8180')}/realms/{os.getenv('KEYCLOAK_REALM', 'platform')}/protocol/openid-connect/token",
        'token_introspection_uri': f"{os.getenv('KEYCLOAK_URL', 'http://localhost:8180')}/realms/{os.getenv('KEYCLOAK_REALM', 'platform')}/protocol/openid-connect/token/introspect"
    }
}

SECRET_KEY = os.getenv('SESSION_SECRET', 'random-secret-key')
OIDC_CLIENT_SECRETS = KEYCLOAK_CONFIG
OIDC_ID_TOKEN_COOKIE_SECURE = False  # Set to True in production with HTTPS
OIDC_REQUIRE_VERIFIED_EMAIL = False
OIDC_OPENID_REALM = os.getenv('KEYCLOAK_REALM', 'platform')
OIDC_SCOPES = ['openid', 'email', 'profile']
```

**Flask App (`app.py`):**
```python
from flask import Flask, g, redirect, url_for
from flask_oidc import OpenIDConnect
import config

app = Flask(__name__)
app.config.from_object(config)

oidc = OpenIDConnect(app)

@app.route('/')
def index():
    if oidc.user_loggedin:
        return redirect(url_for('dashboard'))
    return 'Welcome to Sports Management System. <a href="/login">Login</a>'

@app.route('/login')
@oidc.require_login
def login():
    return redirect(url_for('dashboard'))

@app.route('/dashboard')
@oidc.require_login
def dashboard():
    user_info = oidc.user_getinfo(['preferred_username', 'email', 'sub'])
    return f'''
        <h1>Dashboard</h1>
        <p>Username: {user_info.get('preferred_username')}</p>
        <p>Email: {user_info.get('email')}</p>
        <a href="/logout">Logout</a>
    '''

@app.route('/logout')
def logout():
    oidc.logout()
    return redirect(url_for('index'))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=3001)
```

### 4. Role-Based Access Control (RBAC)

The platform realm includes these roles:
- `user` - Basic access
- `admin` - Administrative access
- `developer` - Development tools access
- `manager` - Management features access

**Example: Protecting routes by role (Node.js):**
```javascript
// Require admin role
app.get('/admin/settings', keycloak.protect('admin'), (req, res) => {
  res.json({ message: 'Admin settings' });
});

// Require manager OR admin role
app.get('/reports', keycloak.protect(['manager', 'admin']), (req, res) => {
  res.json({ message: 'Reports page' });
});

// Check roles programmatically
app.get('/dashboard', keycloak.protect(), (req, res) => {
  const token = req.kauth.grant.access_token;
  const isAdmin = token.hasRole('admin');
  const isManager = token.hasRole('manager');
  
  res.json({
    user: token.content.preferred_username,
    isAdmin,
    isManager
  });
});
```

### 5. Testing the Integration

#### Test User Creation

1. Access Keycloak Admin Console
2. Select "platform" realm
3. Go to Users → Add User
4. Fill in details:
   - Username: `testuser`
   - Email: `testuser@example.com`
   - First Name: `Test`
   - Last Name: `User`
5. Click Save
6. Go to Credentials tab
7. Set password (uncheck "Temporary")
8. Go to Role Mappings tab
9. Assign appropriate roles (e.g., `user`, `manager`)

#### Test Authentication Flow

1. Start your Sports Management System application
2. Access http://localhost:3001
3. You should be redirected to Keycloak login page
4. Login with test user credentials
5. You should be redirected back to your application
6. Verify user information is displayed correctly

#### Test Logout

1. Click logout button in your application
2. You should be logged out from both application and Keycloak
3. Accessing protected routes should redirect to login

### 6. Docker Compose Integration

Add to `docker-compose.yml` in Sports Management System repository:

```yaml
version: '3.8'

services:
  sports-app:
    build: .
    container_name: sports-management
    ports:
      - "3001:3001"
    environment:
      - KEYCLOAK_URL=http://keycloak:8080
      - KEYCLOAK_REALM=platform
      - KEYCLOAK_CLIENT_ID=sports-management
      - KEYCLOAK_CLIENT_SECRET=${KEYCLOAK_CLIENT_SECRET}
      - SESSION_SECRET=${SESSION_SECRET}
    networks:
      - sports-network
      - infrastructure_common-network
    depends_on:
      - keycloak

networks:
  sports-network:
    driver: bridge
  infrastructure_common-network:
    external: true
```

### 7. Production Considerations

#### HTTPS Configuration

Update redirect URIs in Keycloak for production:
```
https://sports.yourdomain.com/*
https://sports.yourdomain.com/callback
```

Update application environment variables:
```env
KEYCLOAK_URL=https://keycloak.yourdomain.com
APP_URL=https://sports.yourdomain.com
```

#### Session Management

- Use Redis or database-backed sessions instead of memory store
- Configure appropriate session timeout
- Enable secure cookies in production

```javascript
// Redis session store example
const RedisStore = require('connect-redis').default;
const { createClient } = require('redis');

const redisClient = createClient({ url: 'redis://localhost:6379' });
redisClient.connect();

app.use(session({
  store: new RedisStore({ client: redisClient }),
  secret: process.env.SESSION_SECRET,
  resave: false,
  saveUninitialized: false,
  cookie: {
    secure: true, // HTTPS only
    httpOnly: true,
    maxAge: 1000 * 60 * 60 * 24 // 24 hours
  }
}));
```

#### Token Refresh

Implement automatic token refresh to maintain user sessions:

```javascript
// Example token refresh logic
setInterval(async () => {
  try {
    await keycloak.grantManager.ensureFreshness(grant);
  } catch (error) {
    console.error('Token refresh failed:', error);
    // Redirect to login
  }
}, 60000); // Check every minute
```

### 8. Monitoring and Logging

**Log Authentication Events:**
```javascript
app.use((req, res, next) => {
  if (req.kauth && req.kauth.grant) {
    console.log(`User ${req.kauth.grant.access_token.content.preferred_username} accessed ${req.path}`);
  }
  next();
});
```

**Monitor Keycloak Metrics:**
- Access Keycloak metrics: http://localhost:8180/metrics
- Configure Prometheus to scrape Keycloak metrics
- View authentication statistics in Grafana

## Troubleshooting

### Issue: Redirect URI Mismatch

**Error:** "Invalid redirect URI"

**Solution:**
1. Verify redirect URIs in Keycloak client configuration exactly match your application
2. Include protocol (http/https), hostname, and port
3. Use wildcard patterns carefully: `http://localhost:3001/*`

### Issue: Invalid Client Credentials

**Error:** "Invalid client or Invalid client credentials"

**Solution:**
1. Verify client secret is correct
2. Check client is enabled in Keycloak
3. Verify realm name matches

### Issue: User Not Authenticated

**Error:** 401 Unauthorized

**Solution:**
1. Check token is being sent in Authorization header
2. Verify token hasn't expired
3. Check user has required roles for the endpoint

### Issue: CORS Errors

**Error:** "CORS policy: No 'Access-Control-Allow-Origin' header"

**Solution:**
1. Configure CORS in Keycloak client settings
2. Add Web Origins: `http://localhost:3001`
3. Enable CORS in your application

## Resources

- [Keycloak Documentation](https://www.keycloak.org/documentation)
- [OpenID Connect Specification](https://openid.net/specs/openid-connect-core-1_0.html)
- [Keycloak Node.js Adapter](https://www.keycloak.org/docs/latest/securing_apps/#_nodejs_adapter)
- [Keycloak JavaScript Adapter](https://www.keycloak.org/docs/latest/securing_apps/#_javascript_adapter)
- [Spring Security OAuth 2.0](https://spring.io/guides/tutorials/spring-boot-oauth2/)

## Support

For SSO integration issues:
1. Check application logs for detailed error messages
2. Review Keycloak admin console for client configuration
3. Verify environment variables are set correctly
4. Consult the main infrastructure documentation: `SSO_CONFIGURATION.md`

---

**Version**: 1.0.0  
**Last Updated**: 2025-11-11  
**Keycloak Version**: 23.0
