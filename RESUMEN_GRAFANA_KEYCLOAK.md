# RESUMEN: Integración de Grafana con Keycloak

## ✅ Lo que se ha hecho

1. **Configuración de Grafana actualizada** en `docker-compose.yml`:
   - ✅ URLs correctas configuradas (localhost:8180 para auth, keycloak:8080 para token/api)
   - ✅ Scopes OAuth incluyen "openid" obligatorio
   - ✅ Configuración de mapeo de roles
   - ✅ PKCE habilitado
   - ✅ Redirect URLs configuradas

2. **Archivo de configuración del realm** verificado en `config/keycloak/platform-realm.json`:
   - ✅ Cliente "grafana" configurado
   - ✅ Secret: eIQJwhA38KstEHUza0NjFRZ4ri0Jzp9W
   - ✅ Redirect URIs correctas
   - ✅ Protocol mappers para roles, email, username

3. **Scripts creados**:
   - ✅ `verify-grafana-keycloak.sh` - Verificar estado de la integración
   - ✅ `import-keycloak-realm.sh` - Importar realm en Keycloak
   - ✅ `setup-grafana-keycloak.sh` - Configurar cliente y crear usuarios
   - ✅ `GRAFANA_KEYCLOAK_INTEGRATION.md` - Documentación completa

## 🔧 Pasos para completar la integración

### Paso 1: Levantar los servicios

```bash
cd /home/queco/Workspaces/platform/infraestructure

# Detener todo
sudo docker-compose down

# Levantar servicios en orden
sudo docker-compose up -d postgresql
sleep 10

sudo docker-compose up -d keycloak
sleep 30  # Esperar a que Keycloak inicie completamente

sudo docker-compose up -d prometheus
sleep 5

sudo docker-compose up -d grafana
sleep 10
```

### Paso 2: Verificar que los servicios estén corriendo

```bash
sudo docker ps | grep -E "keycloak|grafana|prometheus"
```

Deberías ver algo como:
```
grafana      Up X minutes    0.0.0.0:3000->3000/tcp
keycloak     Up X minutes    0.0.0.0:8180->8080/tcp
prometheus   Up X minutes    0.0.0.0:9090->9090/tcp
```

### Paso 3: Verificar conectividad

```bash
# Verificar Keycloak
curl http://localhost:8180/health

# Verificar Grafana
curl http://localhost:3000

# Verificar configuración de Keycloak
curl http://localhost:8180/realms/platform/.well-known/openid-configuration | jq .
```

### Paso 4: Importar el realm en Keycloak

Opción A - Manual (Recomendado):
1. Abrir http://localhost:8180
2. Iniciar sesión con: **admin** / **admin123**
3. Ir a dropdown en la esquina superior izquierda (donde dice "master")
4. Click en "Create Realm"
5. Click en "Browse" y seleccionar: `/home/queco/Workspaces/platform/infraestructure/config/keycloak/platform-realm.json`
6. Click en "Create"

Opción B - Script (si las credenciales funcionan):
```bash
./import-keycloak-realm.sh
```

### Paso 5: Crear un usuario de prueba en Keycloak

1. En Keycloak Admin Console (http://localhost:8180)
2. Seleccionar el realm "**platform**" (dropdown superior izquierdo)
3. Ir a **Users** > **Add user**
4. Configurar:
   - Username: `testuser`
   - Email: `testuser@example.com`
   - Email Verified: **ON**
   - Click "Create"
5. Ir a la pestaña "**Credentials**"
   - Click "Set Password"
   - Password: `test123`
   - Temporary: **OFF**
   - Click "Save"
6. Ir a la pestaña "**Role Mappings**"
   - En "Available Roles" seleccionar **admin**
   - Click "Add selected"

### Paso 6: Probar la integración

1. Abrir en el navegador: **http://localhost:3000**
2. Deberías ver el botón "**Sign in with Keycloak**"
3. Click en el botón
4. Serás redirigido a Keycloak
5. Iniciar sesión con: `testuser` / `test123`
6. Deberías ser redirigido a Grafana autenticado como Admin

## 🐛 Troubleshooting

### Si NO aparece el botón "Sign in with Keycloak":

```bash
# Ver logs de Grafana
sudo docker logs grafana | grep -i oauth

# Verificar variables de entorno
sudo docker inspect grafana | grep -A 30 Env
```

La configuración debe mostrar:
- `GF_AUTH_GENERIC_OAUTH_ENABLED=true`
- `GF_AUTH_GENERIC_OAUTH_SCOPES=openid profile email roles`

### Si aparece error "Invalid parameter value for: scope":

El scope "openid" no está incluido. Verificar en docker-compose.yml:
```yaml
- GF_AUTH_GENERIC_OAUTH_SCOPES=openid profile email roles
```

### Si aparece error "Invalid redirect_uri":

Verificar en Keycloak Admin:
1. Ir a **Clients** > **grafana**
2. En "Valid redirect URIs" debe incluir:
   - `http://localhost:3000/*`
   - `http://grafana.localhost/*`
   - `http://localhost:3000/login/generic_oauth`
   - `http://grafana.localhost/login/generic_oauth`

### Si Grafana no puede conectarse al token endpoint:

```bash
# Verificar que Grafana puede alcanzar a Keycloak
sudo docker exec grafana curl -s http://keycloak:8080/health

# Debería devolver: {"status":"UP",...}
```

### Recrear contenedores si es necesario:

```bash
# Detener y eliminar
sudo docker stop grafana && sudo docker rm grafana
sudo docker stop prometheus && sudo docker rm prometheus

# Recrear con docker-compose
sudo docker-compose up -d prometheus grafana
```

## 📝 Configuración clave

### URLs que usa Grafana:

- **AUTH_URL** (navegador): `http://localhost:8180/realms/platform/protocol/openid-connect/auth`
- **TOKEN_URL** (interno): `http://keycloak:8080/realms/platform/protocol/openid-connect/token`
- **API_URL** (interno): `http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo`

### Cliente de Keycloak:

- **Client ID**: `grafana`
- **Client Secret**: `eIQJwhA38KstEHUza0NjFRZ4ri0Jzp9W`
- **Scopes**: `openid profile email roles`

### Mapeo de roles en Grafana:

- Si el usuario tiene rol `admin` en Keycloak → Admin en Grafana
- Si el usuario tiene rol `editor` en Keycloak → Editor en Grafana
- Todos los demás → Viewer en Grafana

## 📚 Documentación

- **Guía completa**: `GRAFANA_KEYCLOAK_INTEGRATION.md`
- **Configuración del realm**: `config/keycloak/platform-realm.json`
- **Docker Compose**: `docker-compose.yml` (actualizado con OAuth correcto)

## 🎯 URLs de acceso

- **Grafana**: http://localhost:3000
- **Keycloak Admin**: http://localhost:8180
- **Prometheus**: http://localhost:9090

## 🔐 Credenciales

- **Keycloak Admin**: admin / admin123
- **Grafana Local** (fallback): admin / admin
- **Usuario de prueba**: testuser / test123 (después de crearlo)

---

**Estado actual**: Configuración completada en archivos. Pendiente: levantar servicios e importar realm.

