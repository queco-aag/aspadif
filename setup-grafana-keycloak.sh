#!/bin/bash

# Script para configurar el cliente de Grafana en Keycloak
# Este script importa el realm completo o verifica que el cliente de Grafana esté correctamente configurado

KEYCLOAK_URL="http://localhost:8180"
ADMIN_USER="admin"
ADMIN_PASSWORD="admin123"
REALM_NAME="platform"

echo "=========================================="
echo "Configuración del cliente Grafana en Keycloak"
echo "=========================================="
echo ""

# Obtener token de administrador
echo "1. Obteniendo token de administrador..."
TOKEN_RESPONSE=$(curl -s -X POST \
  "${KEYCLOAK_URL}/realms/master/protocol/openid-connect/token" \
  -H "Content-Type: application/x-www-form-urlencoded" \
  -d "username=${ADMIN_USER}" \
  -d "password=${ADMIN_PASSWORD}" \
  -d "grant_type=password" \
  -d "client_id=admin-cli")

ACCESS_TOKEN=$(echo $TOKEN_RESPONSE | grep -o '"access_token":"[^"]*"' | cut -d'"' -f4)

if [ -z "$ACCESS_TOKEN" ]; then
    echo "❌ Error: No se pudo obtener el token de acceso"
    echo "Respuesta: $TOKEN_RESPONSE"
    exit 1
fi
echo "✓ Token obtenido correctamente"
echo ""

# Verificar si el realm existe
echo "2. Verificando realm 'platform'..."
REALM_CHECK=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}")

if echo "$REALM_CHECK" | grep -q "\"realm\":\"${REALM_NAME}\""; then
    echo "✓ El realm 'platform' existe"
else
    echo "⚠ El realm 'platform' no existe. Importando..."

    # Importar el realm completo
    curl -s -X POST \
      "${KEYCLOAK_URL}/admin/realms" \
      -H "Authorization: Bearer ${ACCESS_TOKEN}" \
      -H "Content-Type: application/json" \
      -d @config/keycloak/platform-realm.json

    echo "✓ Realm importado"
fi
echo ""

# Verificar/obtener el cliente de Grafana
echo "3. Verificando cliente 'grafana'..."
CLIENT_DATA=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/clients?clientId=grafana")

if echo "$CLIENT_DATA" | grep -q "\"clientId\":\"grafana\""; then
    echo "✓ El cliente 'grafana' existe"
    CLIENT_ID=$(echo $CLIENT_DATA | grep -o '"id":"[^"]*"' | head -1 | cut -d'"' -f4)
    echo "  Client UUID: $CLIENT_ID"

    # Obtener detalles del cliente
    echo ""
    echo "4. Configuración actual del cliente Grafana:"
    curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
      "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/clients/${CLIENT_ID}" | \
      grep -E '"clientId"|"enabled"|"redirectUris"|"webOrigins"|"secret"' | head -10
else
    echo "❌ El cliente 'grafana' no existe"
    echo "⚠ Necesitas importar el realm completo o crear el cliente manualmente"
fi
echo ""

echo "=========================================="
echo "Creación de usuario de prueba"
echo "=========================================="
echo ""
echo "¿Deseas crear un usuario de prueba? (s/n)"
read -r CREATE_USER

if [ "$CREATE_USER" = "s" ] || [ "$CREATE_USER" = "S" ]; then
    echo "Nombre de usuario:"
    read -r USERNAME
    echo "Email:"
    read -r EMAIL
    echo "Contraseña:"
    read -s PASSWORD
    echo ""

    # Crear usuario
    echo "Creando usuario..."
    USER_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST \
      "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/users" \
      -H "Authorization: Bearer ${ACCESS_TOKEN}" \
      -H "Content-Type: application/json" \
      -d "{
        \"username\": \"${USERNAME}\",
        \"email\": \"${EMAIL}\",
        \"enabled\": true,
        \"emailVerified\": true
      }")

    HTTP_CODE=$(echo "$USER_RESPONSE" | tail -1)

    if [ "$HTTP_CODE" = "201" ]; then
        echo "✓ Usuario creado"

        # Obtener el ID del usuario
        USER_ID=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
          "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/users?username=${USERNAME}" | \
          grep -o '"id":"[^"]*"' | head -1 | cut -d'"' -f4)

        # Establecer contraseña
        curl -s -X PUT \
          "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/users/${USER_ID}/reset-password" \
          -H "Authorization: Bearer ${ACCESS_TOKEN}" \
          -H "Content-Type: application/json" \
          -d "{
            \"type\": \"password\",
            \"value\": \"${PASSWORD}\",
            \"temporary\": false
          }"
        echo "✓ Contraseña establecida"

        # Obtener rol 'admin'
        ROLE_DATA=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
          "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/roles/admin")

        # Asignar rol admin
        curl -s -X POST \
          "${KEYCLOAK_URL}/admin/realms/${REALM_NAME}/users/${USER_ID}/role-mappings/realm" \
          -H "Authorization: Bearer ${ACCESS_TOKEN}" \
          -H "Content-Type: application/json" \
          -d "[${ROLE_DATA}]"
        echo "✓ Rol 'admin' asignado"

        echo ""
        echo "Usuario creado exitosamente:"
        echo "  Usuario: ${USERNAME}"
        echo "  Email: ${EMAIL}"
        echo "  Rol: admin"
    else
        echo "❌ Error al crear usuario"
        echo "$USER_RESPONSE"
    fi
fi

echo ""
echo "=========================================="
echo "Resumen"
echo "=========================================="
echo ""
echo "URLs de prueba:"
echo "  Grafana: http://localhost:3000 o http://grafana.localhost"
echo "  Keycloak: http://localhost:8180 o http://keycloak.localhost"
echo ""
echo "Para probar la integración:"
echo "1. Abre http://localhost:3000"
echo "2. Haz clic en 'Sign in with Keycloak'"
echo "3. Inicia sesión con las credenciales del usuario que creaste"
echo ""

