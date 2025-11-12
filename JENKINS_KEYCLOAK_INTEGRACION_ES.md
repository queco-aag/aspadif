# Guía Rápida: Integración Jenkins-Keycloak

## Resumen

Esta guía te ayudará a configurar Jenkins con Keycloak para autenticación SSO usando OpenID Connect.

## Credenciales por Defecto

### Consola de Administración de Keycloak
- **URL**: http://localhost:8180
- **Usuario**: `admin`
- **Contraseña**: `admin123`

### Cliente Jenkins en Keycloak
- **Client ID**: `jenkins`
- **Client Secret**: `jenkins-client-secret-change-in-production`
- **Realm**: `platform`

⚠️ **IMPORTANTE**: ¡Cambia el client secret en producción!

## Pasos de Configuración

### Paso 1: Instalar el Plugin de OpenID Connect en Jenkins

1. Accede a Jenkins en http://localhost:8081
2. Ve a **Administrar Jenkins** → **Administrar Plugins**
3. Haz clic en la pestaña **Disponibles**
4. Busca "OpenID Connect Authentication"
5. Selecciona el **OpenID Connect Authentication Plugin**
6. Haz clic en **Instalar sin reiniciar**

### Paso 2: Verificar Configuración en Keycloak

La configuración de Keycloak ya está lista en el archivo `platform-realm.json`. Verifica:

1. Accede a la consola de administración de Keycloak en http://localhost:8180
2. Inicia sesión (admin / admin123)
3. Selecciona el realm **platform** (menú desplegable arriba a la izquierda)
4. Ve a **Clients** → **jenkins**
5. En la pestaña **Credentials**, copia el **Client Secret**

### Paso 3: Configurar Seguridad en Jenkins

1. Ve a **Administrar Jenkins** → **Configurar Seguridad Global**
2. En **Security Realm**, selecciona **Login with Openid Connect**
3. Configura los siguientes valores:

   **Client ID**: `jenkins`
   
   **Client Secret**: `jenkins-client-secret-change-in-production`
   
   **Modo de Configuración**: Selecciona **Automatic configuration**
   
   **Well-known configuration endpoint**:
   ```
   http://keycloak:8080/realms/platform/.well-known/openid-configuration
   ```
   
   > **Nota**: Usa `keycloak:8080` si Jenkins corre en Docker.
   > Si Jenkins corre fuera de Docker, usa `http://localhost:8180/realms/platform/.well-known/openid-configuration`

4. En **Authorization**, puedes elegir:
   - **Logged-in users can do anything**: Opción simple para pruebas
   - **Matrix-based security**: Para control más granular

5. Haz clic en **Guardar**

6. **NO CIERRES SESIÓN** todavía - abre una ventana de incógnito para probar

### Paso 4: Crear un Usuario de Prueba en Keycloak

1. En la consola de administración de Keycloak, selecciona el realm **platform**
2. Ve a **Users** → **Add user**
3. Completa el formulario:
   - **Username**: `jenkins-admin` (o cualquier nombre)
   - **Email**: `admin@ejemplo.com`
   - **First Name**: `Jenkins`
   - **Last Name**: `Admin`
   - **Email Verified**: `ON`
   - **Enabled**: `ON`
4. Haz clic en **Save**
5. Ve a la pestaña **Credentials**
6. Establece una contraseña:
   - **Password**: `TuContraseñaSegura123!`
   - **Password Confirmation**: `TuContraseñaSegura123!`
   - **Temporary**: `OFF`
7. Haz clic en **Set Password**
8. Ve a la pestaña **Role Mappings**
9. Asigna roles:
   - Selecciona `admin` y `developer` de Available Roles
   - Haz clic en **Add selected**

### Paso 5: Probar la Configuración

1. Abre una **ventana de incógnito/privada**
2. Ve a http://localhost:8081
3. Deberías ser redirigido a la página de login de Keycloak
4. Inicia sesión con el usuario que creaste
5. Deberías ser redirigido de vuelta a Jenkins y estar autenticado

## Solución de Problemas Comunes

### Error: "redirect_uri_mismatch"

**Solución**: 
- Verifica que las URIs de redirección en el cliente de Keycloak coincidan exactamente
- Asegúrate de haber agregado `http://localhost:8081/securityRealm/finishLogin`

### Error: "Client not found" o "Invalid client credentials"

**Solución**:
- Verifica que el Client ID sea exactamente `jenkins`
- Verifica que el Client Secret coincida entre Jenkins y Keycloak
- Asegúrate de usar el realm **platform**, no el realm master

### No puedo acceder a Keycloak desde el contenedor de Jenkins

**Solución**:
- Usa el hostname interno de la red Docker: `http://keycloak:8080`
- Verifica que ambos servicios estén en la misma red Docker
- Prueba la conectividad: `docker compose exec jenkins curl http://keycloak:8080/realms/platform/.well-known/openid-configuration`

### El usuario inició sesión pero no tiene permisos

**Solución**:
- Configura la autorización de Jenkins correctamente
- Mapea los roles/grupos de Keycloak a los permisos de Jenkins
- Asigna roles apropiados al usuario en Keycloak

## URLs de Referencia

### Endpoints de Keycloak (Red interna de Docker)

- **Configuración well-known**: `http://keycloak:8080/realms/platform/.well-known/openid-configuration`
- **Endpoint de autorización**: `http://keycloak:8080/realms/platform/protocol/openid-connect/auth`
- **Endpoint de token**: `http://keycloak:8080/realms/platform/protocol/openid-connect/token`
- **Endpoint de UserInfo**: `http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo`

### Endpoints de Keycloak (Acceso externo)

Reemplaza `keycloak:8080` con `localhost:8180` para acceso externo.

## Checklist de Verificación

- [ ] Plugin OpenID Connect de Jenkins instalado
- [ ] Realm `platform` de Keycloak existe
- [ ] Cliente jenkins configurado en Keycloak
- [ ] Client secret copiado a Jenkins
- [ ] URIs de redirección incluyen el callback finishLogin
- [ ] Usuario de prueba creado en Keycloak
- [ ] Prueba de login exitosa en ventana de incógnito
- [ ] Usuario tiene permisos apropiados en Jenkins
- [ ] Client secret cambiado del valor por defecto (para producción)

## Documentación Completa

Para instrucciones detalladas en inglés, consulta: [JENKINS_KEYCLOAK_INTEGRATION.md](JENKINS_KEYCLOAK_INTEGRATION.md)

## ¿Necesitas Usuario y Contraseñas?

Las credenciales por defecto son:

**Keycloak Admin:**
- Usuario: `admin`
- Contraseña: `admin123`

**Cliente Jenkins:**
- Client ID: `jenkins`
- Client Secret: `jenkins-client-secret-change-in-production`

**Usuarios de prueba:**
Necesitas crearlos siguiendo el Paso 4 de esta guía.

Si necesitas otros usuarios o contraseñas específicas, por favor indícalo y puedo ayudarte a configurarlos.

---

**Versión**: 1.0.0  
**Última Actualización**: 2025-11-12
