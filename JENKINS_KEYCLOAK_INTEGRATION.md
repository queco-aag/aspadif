# Jenkins - Keycloak Integration Guide

## Overview

This guide provides step-by-step instructions to configure Jenkins with Keycloak for Single Sign-On (SSO) authentication using OpenID Connect.

## Prerequisites

- Jenkins running at http://localhost:8081
- Keycloak running at http://localhost:8180
- Access to Jenkins with administrator privileges
- Access to Keycloak admin console

## Default Credentials

### Keycloak Admin Console
- **URL**: http://localhost:8180
- **Username**: `admin`
- **Password**: `admin123`

### Jenkins Client in Keycloak
- **Client ID**: `jenkins`
- **Client Secret**: `jenkins-client-secret-change-in-production`
- **Realm**: `platform`

⚠️ **IMPORTANT**: Change the client secret in production!

## Step-by-Step Configuration

### Step 1: Install Jenkins OpenID Connect Plugin

1. Access Jenkins at http://localhost:8081
2. Go to **Manage Jenkins** → **Manage Plugins**
3. Click on the **Available** tab
4. Search for "OpenID Connect Authentication"
5. Select the **OpenID Connect Authentication Plugin**
6. Click **Install without restart**
7. Wait for the installation to complete

### Step 2: Verify Keycloak Configuration

1. Access Keycloak admin console at http://localhost:8180
2. Login with admin credentials (admin / admin123)
3. Select the **platform** realm from the dropdown (top left)
4. Navigate to **Clients** in the left menu
5. Find and click on the **jenkins** client
6. Verify the following settings:

   **Settings Tab:**
   - Client ID: `jenkins`
   - Client Protocol: `openid-connect`
   - Access Type: `confidential`
   - Standard Flow Enabled: `ON`
   - Direct Access Grants Enabled: `ON`
   - Valid Redirect URIs:
     - `http://localhost:8081/*`
     - `http://jenkins.localhost/*`
     - `http://localhost:8081/securityRealm/finishLogin`
     - `http://jenkins.localhost/securityRealm/finishLogin`
   - Web Origins:
     - `http://localhost:8081`
     - `http://jenkins.localhost`

   **Credentials Tab:**
   - Copy the **Client Secret** (you'll need this in Step 3)
   - Default secret: `jenkins-client-secret-change-in-production`

### Step 3: Configure Jenkins Security

1. Go to **Manage Jenkins** → **Configure Global Security**

2. Under **Security Realm**, select **Login with Openid Connect**

3. Configure the following settings:

   **Client ID**: `jenkins`
   
   **Client Secret**: `jenkins-client-secret-change-in-production`
   (or the secret you copied from Keycloak)

   **Configuration Mode**: Select **Automatic configuration**
   
   **Well-known configuration endpoint**:
   ```
   http://keycloak:8080/realms/platform/.well-known/openid-configuration
   ```
   
   > **Note**: Use `keycloak:8080` (internal Docker network) if Jenkins runs in Docker.
   > If Jenkins runs outside Docker, use `http://localhost:8180/realms/platform/.well-known/openid-configuration`

   **OR Manual Configuration Mode**:
   
   If automatic configuration doesn't work, use manual mode with these settings:
   
   - **Token server url**:
     ```
     http://keycloak:8080/realms/platform/protocol/openid-connect/token
     ```
   
   - **Authorization server url**:
     ```
     http://keycloak:8080/realms/platform/protocol/openid-connect/auth
     ```
   
   - **UserInfo server url**:
     ```
     http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo
     ```
   
   - **Token field to check**: `sub` or `preferred_username`
   
   - **Full name field name**: `name`
   
   - **Email field name**: `email`
   
   - **Groups field name**: `groups`
   
   - **Scopes**: `openid profile email`

4. Under **Authorization**, configure according to your needs:
   - **Logged-in users can do anything**: Simple option for testing
   - **Matrix-based security**: For more granular control
   - **Role-based matrix authorization strategy**: Map Keycloak roles to Jenkins permissions

5. Click **Save**

6. **DO NOT LOGOUT** yet - open a new incognito/private browser window to test

### Step 4: Test the Configuration

1. Open a new **incognito/private browser window**
2. Navigate to http://localhost:8081
3. You should be redirected to Keycloak login page
4. If you don't have a test user yet, create one (see Step 5)
5. Login with a Keycloak user from the platform realm
6. You should be redirected back to Jenkins and logged in

### Step 5: Create Test Users in Keycloak

1. In Keycloak admin console, select the **platform** realm
2. Go to **Users** → **Add user**
3. Fill in the form:
   - **Username**: `jenkins-admin` (or any username)
   - **Email**: `admin@example.com`
   - **First Name**: `Jenkins`
   - **Last Name**: `Admin`
   - **Email Verified**: `ON`
   - **Enabled**: `ON`
4. Click **Save**
5. Go to the **Credentials** tab
6. Set a password:
   - **Password**: `YourSecurePassword123!`
   - **Password Confirmation**: `YourSecurePassword123!`
   - **Temporary**: `OFF` (so user doesn't have to change it)
7. Click **Set Password**
8. Go to the **Role Mappings** tab
9. Assign roles:
   - Select `admin` and `developer` from Available Roles
   - Click **Add selected**

### Step 6: Configure Jenkins Authorization (Optional)

To map Keycloak roles to Jenkins permissions:

1. Go to **Manage Jenkins** → **Configure Global Security**
2. Under **Authorization**, select **Role-Based Strategy** or **Matrix-based security**
3. Add users or groups from Keycloak:
   - Format: `username` (e.g., `jenkins-admin`)
   - Or group: `group-name` (e.g., `Developers`)
4. Assign permissions to each user/group
5. Click **Save**

## Troubleshooting

### Issue: "Error: redirect_uri_mismatch"

**Solution**: 
- Check that redirect URIs in Keycloak client match exactly
- Ensure you've added `http://localhost:8081/securityRealm/finishLogin`
- Protocol (http/https) must match exactly

### Issue: "Client not found" or "Invalid client credentials"

**Solution**:
- Verify Client ID is exactly `jenkins`
- Check that Client Secret matches between Jenkins and Keycloak
- Ensure you're using the **platform** realm, not the master realm

### Issue: Cannot access Keycloak from Jenkins container

**Solution**:
- Use the internal Docker network hostname: `http://keycloak:8080`
- Verify both services are on the same Docker network
- Test connectivity: `docker compose exec jenkins curl http://keycloak:8080/realms/platform/.well-known/openid-configuration`

### Issue: "Error: invalid_grant" or "Error: unauthorized_client"

**Solution**:
- Verify the realm is set to `platform`
- Check that Standard Flow is enabled in Keycloak client settings
- Ensure Direct Access Grants is enabled
- Clear browser cache and cookies

### Issue: Jenkins redirects to Keycloak but doesn't come back

**Solution**:
- Check Jenkins logs: `docker compose logs jenkins`
- Verify redirect URIs include the finishLogin callback
- Check that Web Origins are properly configured
- Ensure there are no network connectivity issues

### Issue: User logged in but has no permissions

**Solution**:
- Configure Jenkins Authorization properly
- Map Keycloak roles/groups to Jenkins permissions
- Assign appropriate roles to the user in Keycloak

## URLs Reference

### Keycloak Endpoints (Internal Docker Network)

- **Well-known configuration**: `http://keycloak:8080/realms/platform/.well-known/openid-configuration`
- **Authorization endpoint**: `http://keycloak:8080/realms/platform/protocol/openid-connect/auth`
- **Token endpoint**: `http://keycloak:8080/realms/platform/protocol/openid-connect/token`
- **UserInfo endpoint**: `http://keycloak:8080/realms/platform/protocol/openid-connect/userinfo`
- **Logout endpoint**: `http://keycloak:8080/realms/platform/protocol/openid-connect/logout`

### Keycloak Endpoints (External Access)

Replace `keycloak:8080` with `localhost:8180` for external access.

## Security Best Practices

1. **Change Default Client Secret**: 
   - Generate a strong secret in Keycloak
   - Update Jenkins configuration with the new secret

2. **Use HTTPS in Production**:
   - Configure SSL/TLS certificates
   - Update all URLs to use https://
   - Set `sslRequired` to `all` in Keycloak realm settings

3. **Configure Role-Based Access**:
   - Map Keycloak roles to Jenkins permissions
   - Follow principle of least privilege
   - Regular audit of user permissions

4. **Enable Audit Logging**:
   - Enable Keycloak event logging
   - Monitor login attempts and failures
   - Set up alerts for suspicious activity

5. **Regular Backups**:
   - Backup Keycloak configuration
   - Backup Jenkins configuration
   - Test restore procedures

## Advanced Configuration

### Custom User Attribute Mapping

To map custom Keycloak user attributes to Jenkins:

1. In Keycloak, go to **Clients** → **jenkins** → **Mappers**
2. Click **Create**
3. Configure the mapper:
   - **Name**: Custom attribute name
   - **Mapper Type**: User Attribute
   - **User Attribute**: Source attribute in Keycloak
   - **Token Claim Name**: Target claim name
   - **Claim JSON Type**: String
   - Add to ID token, access token, and userinfo

### Group-Based Authorization

1. Create groups in Keycloak (Developers, Administrators, etc.)
2. Assign users to groups
3. In Jenkins, use group names for authorization
4. Groups mapper is already configured in the client

### Using Environment Variables

For containerized Jenkins, you can configure OIDC via environment variables:

```yaml
environment:
  JENKINS_OPTS: "--argumentsRealm.passwd.jenkins-admin=admin --argumentsRealm.roles.jenkins-admin=admin"
  # Add OIDC configuration via Jenkins Configuration as Code (JCasC)
```

## Verification Checklist

- [ ] Jenkins OpenID Connect plugin installed
- [ ] Keycloak `platform` realm exists
- [ ] Jenkins client configured in Keycloak
- [ ] Client secret copied to Jenkins
- [ ] Redirect URIs include finishLogin callback
- [ ] Test user created in Keycloak
- [ ] Successful login test in incognito window
- [ ] User has appropriate permissions in Jenkins
- [ ] Logout works correctly
- [ ] Client secret changed from default (for production)

## Support

For issues related to:
- **Jenkins plugin**: Check Jenkins logs and plugin documentation
- **Keycloak configuration**: Review Keycloak admin console and logs
- **Network connectivity**: Verify Docker network configuration
- **General SSO issues**: Consult [SSO_CONFIGURATION.md](SSO_CONFIGURATION.md)

## Additional Resources

- [Jenkins OIDC Plugin Documentation](https://plugins.jenkins.io/oic-auth/)
- [Keycloak Documentation](https://www.keycloak.org/documentation)
- [OpenID Connect Specification](https://openid.net/specs/openid-connect-core-1_0.html)
- [SSO_CONFIGURATION.md](SSO_CONFIGURATION.md) - Platform SSO overview

---

**Version**: 1.0.0  
**Last Updated**: 2025-11-12  
**Tested with**: Jenkins LTS, Keycloak 23.0
