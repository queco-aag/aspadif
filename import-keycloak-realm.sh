#!/bin/bash

# Script para importar el realm de Keycloak

KEYCLOAK_URL="http://localhost:8180"
ADMIN_USER="admin"
ADMIN_PASSWORD="admin123"
REALM_FILE="/home/queco/Workspaces/platform/infraestructure/config/keycloak/platform-realm.json"

echo "=========================================="
echo "Importando realm 'platform' en Keycloak"
echo "=========================================="
echo ""

# Verificar que el archivo existe
if [ ! -f "$REALM_FILE" ]; then
    echo "❌ Error: No se encuentra el archivo $REALM_FILE"
    exit 1
fi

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
echo "✓ Token obtenido"
echo ""

# Verificar si el realm ya existe
echo "2. Verificando si el realm 'platform' ya existe..."
REALM_CHECK=$(curl -s -o /dev/null -w "%{http_code}" \
  -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  "${KEYCLOAK_URL}/admin/realms/platform")

if [ "$REALM_CHECK" = "200" ]; then
    echo "⚠ El realm 'platform' ya existe. ¿Deseas eliminarlo y reimportarlo? (s/n)"
    read -r REIMPORT

    if [ "$REIMPORT" = "s" ] || [ "$REIMPORT" = "S" ]; then
        echo "Eliminando realm existente..."
        curl -s -X DELETE \
          -H "Authorization: Bearer ${ACCESS_TOKEN}" \
          "${KEYCLOAK_URL}/admin/realms/platform"
        echo "✓ Realm eliminado"
    else
        echo "Cancelando importación"
        exit 0
    fi
fi
echo ""

# Importar el realm
echo "3. Importando realm..."
IMPORT_RESPONSE=$(curl -s -w "\n%{http_code}" -X POST \
  "${KEYCLOAK_URL}/admin/realms" \
  -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  -H "Content-Type: application/json" \
  -d @"${REALM_FILE}")

HTTP_CODE=$(echo "$IMPORT_RESPONSE" | tail -1)

if [ "$HTTP_CODE" = "201" ]; then
    echo "✓ Realm importado exitosamente"
else
    echo "❌ Error al importar realm (código HTTP: $HTTP_CODE)"
    echo "$IMPORT_RESPONSE" | head -n -1
    exit 1
fi
echo ""

# Verificar que el cliente de Grafana existe
echo "4. Verificando cliente 'grafana'..."
sleep 2
CLIENT_CHECK=$(curl -s -H "Authorization: Bearer ${ACCESS_TOKEN}" \
  "${KEYCLOAK_URL}/admin/realms/platform/clients?clientId=grafana")

if echo "$CLIENT_CHECK" | grep -q '"clientId":"grafana"'; then
    echo "✓ Cliente 'grafana' configurado correctamente"
    echo ""
    echo "Detalles del cliente:"
    echo "$CLIENT_CHECK" | grep -o '"redirectUris":\[[^]]*\]' | head -1
else
    echo "❌ El cliente 'grafana' no se encontró en el realm"
fi
echo ""

echo "=========================================="
echo "Importación completada"
echo "=========================================="
echo ""
echo "Ahora puedes:"
echo "1. Acceder a Keycloak: http://localhost:8180"
echo "2. Iniciar sesión como admin/admin123"
echo "3. Ir al realm 'platform'"
echo "4. Crear usuarios en Users > Add user"
echo "5. Asignar roles a los usuarios"
echo ""

