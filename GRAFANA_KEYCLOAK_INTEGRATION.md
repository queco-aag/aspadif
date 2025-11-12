# Guía Completa: Integración de Grafana con Keycloak

## Problema Identificado

La integración de Grafana con Keycloak SSO no funciona debido a:

1. **URLs incorrectas**: Grafana intenta conectarse a Keycloak usando URLs que no coinciden con el puerto real
2. **Configuración de scopes**: Los scopes OAuth necesitan incluir "openid" obligatoriamente
3. **Configuración del cliente**: El cliente de Grafana en Keycloak necesita configuración específica

## Solución Implementada

### 1. Configuración de Grafana en docker-compose.yml

La configuración de Grafana debe incluir las siguientes variables de entorno:

```yaml
grafana:
  image: grafana/grafana:latest
  container_name: grafana
  restart: unless-stopped
  ports:
    - "3000:3000"
  volumes:
    - ./config/grafana/provisioning:/etc/grafana/provisioning:ro
    - grafana-data:/var/lib/grafana
  environment:
    - GF_SECURITY_ADMIN_PASSWORD=admin
    - GF_USERS_ALLOW_SIGN_UP=false
    - GF_SERVER_ROOT_URL=http://grafana.localhost
    
    # OAuth Configuration
    - GF_AUTH_GENERIC_OAUTH_ENABLED=true
    - GF_AUTH_GENERIC_OAUTH_NAME=Keycloak
    - GF_AUTH_GENERIC_OAUTH_CLIENT_ID=grafana
    - GF_AUTH_GENERIC_OAUTH_CLIENT_SECRET=eIQJwhA38KstEHUza0NjFRZ4ri0Jzp9W
    
    # IMPORTANTE: Incluir "openid" en los scopes
    - GF_AUTH_GENERIC_OAUTH_SCOPES=openid profile email roles
    
    # URLs de OAuth - Nota las diferencias:
    # auth_url usa localhost:8180 (acceso desde navegador)
    # token_url y api_url usan keycloak:8080 (comunicación interna entre contenedores)
    - GF_AUTH_GENERIC_OAUTH_AUTH_URL=http://localhost:8180/realms/platform/protocol/openid-connect/auth
    - GF_AUTH_GENERIC_OAUTH_TOKEN_URL=http://keycloak:8080/realms/platform/protocol/openid-connect/token
    - GF_AUTH_GENERIC_OAUTH_API_URL=http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo
    
    # Configuración de roles
    - GF_AUTH_GENERIC_OAUTH_ROLE_ATTRIBUTE_PATH=contains(roles[*], 'admin') && 'Admin' || contains(roles[*], 'editor') && 'Editor' || 'Viewer'
    
    # Otras opciones
    - GF_AUTH_GENERIC_OAUTH_ALLOW_SIGN_UP=true
    - GF_AUTH_SIGNOUT_REDIRECT_URL=http://localhost:8180/realms/platform/protocol/openid-connect/logout?redirect_uri=http://grafana.localhost
    - GF_AUTH_OAUTH_AUTO_LOGIN=false
    - GF_AUTH_GENERIC_OAUTH_TLS_SKIP_VERIFY_INSECURE=true
    - GF_AUTH_GENERIC_OAUTH_USE_PKCE=true
  networks:
    - common-network
  depends_on:
    - prometheus
    - keycloak
```

### 2. Configuración del Cliente Grafana en Keycloak

El archivo `config/keycloak/platform-realm.json` debe incluir el cliente de Grafana:

```json
{
  "clientId": "grafana",
  "name": "Grafana Monitoring",
  "enabled": true,
  "protocol": "openid-connect",
  "publicClient": false,
  "bearerOnly": false,
  "standardFlowEnabled": true,
  "implicitFlowEnabled": false,
  "directAccessGrantsEnabled": true,
  "serviceAccountsEnabled": false,
  "authorizationServicesEnabled": false,
  "secret": "eIQJwhA38KstEHUza0NjFRZ4ri0Jzp9W",
  "redirectUris": [
    "http://localhost:3000/*",
    "http://grafana.localhost/*",
    "http://localhost:3000/login/generic_oauth",
    "http://grafana.localhost/login/generic_oauth"
  ],
  "webOrigins": [
    "http://localhost:3000",
    "http://grafana.localhost"
  ],
  "baseUrl": "http://localhost:3000",
  "adminUrl": "http://localhost:3000",
  "defaultRoles": ["user"],
  "fullScopeAllowed": true,
  "protocolMappers": [
    {
      "name": "username",
      "protocol": "openid-connect",
      "protocolMapper": "oidc-usermodel-property-mapper",
      "consentRequired": false,
      "config": {
        "userinfo.token.claim": "true",
        "user.attribute": "username",
        "id.token.claim": "true",
        "access.token.claim": "true",
        "claim.name": "preferred_username",
        "jsonType.label": "String"
      }
    },
    {
      "name": "email",
      "protocol": "openid-connect",
      "protocolMapper": "oidc-usermodel-property-mapper",
      "consentRequired": false,
      "config": {
        "userinfo.token.claim": "true",
        "user.attribute": "email",
        "id.token.claim": "true",
        "access.token.claim": "true",
        "claim.name": "email",
        "jsonType.label": "String"
      }
    },
    {
      "name": "roles",
      "protocol": "openid-connect",
      "protocolMapper": "oidc-usermodel-realm-role-mapper",
      "consentRequired": false,
      "config": {
        "multivalued": "true",
        "userinfo.token.claim": "true",
        "id.token.claim": "true",
        "access.token.claim": "true",
        "claim.name": "roles",
        "jsonType.label": "String"
      }
    },
    {
      "name": "groups",
      "protocol": "openid-connect",
      "protocolMapper": "oidc-group-membership-mapper",
      "consentRequired": false,
      "config": {
        "full.path": "false",
        "id.token.claim": "true",
        "access.token.claim": "true",
        "claim.name": "groups",
        "userinfo.token.claim": "true"
      }
    }
  ]
}
```

## Pasos para Implementar la Solución

### Paso 1: Detener los contenedores actuales

```bash
cd /home/queco/Workspaces/platform/infraestructure
sudo docker-compose down
```

### Paso 2: Limpiar volúmenes de Keycloak (si es necesario un reinicio limpio)

```bash
sudo docker volume rm infraestructure_keycloak-data
```

### Paso 3: Levantar los servicios

```bash
sudo docker-compose up -d postgresql
sleep 10
sudo docker-compose up -d keycloak
sleep 30  # Esperar a que Keycloak inicie completamente
sudo docker-compose up -d prometheus grafana
```

### Paso 4: Importar el realm de Keycloak

Esperar a que Keycloak esté completamente iniciado (aproximadamente 1 minuto) y luego ejecutar:

```bash
./import-keycloak-realm.sh
```

### Paso 5: Crear un usuario de prueba

1. Acceder a Keycloak: http://localhost:8180
2. Iniciar sesión con admin/admin123
3. Seleccionar el realm "platform"
4. Ir a Users > Add user
5. Crear un usuario:
   - Username: testuser
   - Email: testuser@example.com
   - Email Verified: ON
6. Guardar
7. Ir a la pestaña "Credentials"
8. Set Password: test123 (desmarcar "Temporary")
9. Ir a la pestaña "Role Mappings"
10. Asignar el rol "admin" desde "Available Roles"

### Paso 6: Probar la integración

1. Abrir Grafana: http://localhost:3000
2. Hacer clic en "Sign in with Keycloak"
3. Iniciar sesión con testuser/test123
4. Deberías ser redirigido a Grafana autenticado como Admin

## Troubleshooting

### Error: "Invalid parameter value for: scope"

**Causa**: El scope "openid" no está incluido en GF_AUTH_GENERIC_OAUTH_SCOPES

**Solución**: Asegurarse de que la variable incluya: `openid profile email roles`

### Error: "Invalid redirect_uri"

**Causa**: Las URLs de redirección en Keycloak no coinciden con las URLs de Grafana

**Solución**: Verificar que en el cliente de Keycloak estén configuradas:
- http://localhost:3000/*
- http://grafana.localhost/*
- http://localhost:3000/login/generic_oauth
- http://grafana.localhost/login/generic_oauth

### Error de conexión al token endpoint

**Causa**: Grafana no puede alcanzar a Keycloak usando la URL configurada

**Solución**: 
- Para `auth_url`: usar `localhost:8180` (el navegador hace la petición)
- Para `token_url` y `api_url`: usar `keycloak:8080` (comunicación interna de Docker)

### No aparece el botón "Sign in with Keycloak"

**Causa**: GF_AUTH_GENERIC_OAUTH_ENABLED no está en true

**Solución**: Verificar la configuración en docker-compose.yml y recrear el contenedor

### Usuario autenticado pero sin permisos

**Causa**: El mapeo de roles no está funcionando correctamente

**Solución**: Verificar que:
1. El usuario tenga roles asignados en Keycloak
2. El protocolMapper "roles" esté configurado en el cliente
3. GF_AUTH_GENERIC_OAUTH_ROLE_ATTRIBUTE_PATH esté correctamente configurado

## Scripts de Utilidad

### verify-grafana-keycloak.sh
Verifica el estado de la integración y muestra información de diagnóstico.

```bash
./verify-grafana-keycloak.sh
```

### import-keycloak-realm.sh
Importa el realm de platform con todos los clientes configurados.

```bash
./import-keycloak-realm.sh
```

### setup-grafana-keycloak.sh
Script interactivo para configurar el cliente y crear usuarios de prueba.

```bash
./setup-grafana-keycloak.sh
```

## Referencias

- [Grafana OAuth Configuration](https://grafana.com/docs/grafana/latest/setup-grafana/configure-security/configure-authentication/generic-oauth/)
- [Keycloak Docker Setup](https://www.keycloak.org/server/containers)
- [OpenID Connect Integration](https://www.keycloak.org/docs/latest/securing_apps/#_oidc)

## URLs de Acceso

- **Grafana**: http://localhost:3000 o http://grafana.localhost
- **Keycloak Admin**: http://localhost:8180 o http://keycloak.localhost
- **Prometheus**: http://localhost:9090

## Credenciales por Defecto

- **Keycloak Admin**: admin / admin123
- **Grafana Admin Local**: admin / admin (solo si OAuth falla)
- **Usuario de Prueba**: testuser / test123 (después de crearlo)


