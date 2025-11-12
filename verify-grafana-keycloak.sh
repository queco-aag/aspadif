#!/bin/bash

echo "=========================================="
echo "Verificación de integración Grafana-Keycloak"
echo "=========================================="
echo ""

# Colores para salida
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Verificar si los contenedores están ejecutándose
echo "1. Verificando estado de contenedores..."
if sudo docker ps | grep -q "keycloak"; then
    echo -e "${GREEN}✓${NC} Keycloak está ejecutándose"
else
    echo -e "${RED}✗${NC} Keycloak NO está ejecutándose"
fi

if sudo docker ps | grep -q "grafana"; then
    echo -e "${GREEN}✓${NC} Grafana está ejecutándose"
else
    echo -e "${RED}✗${NC} Grafana NO está ejecutándose"
fi
echo ""

# Verificar conectividad a Keycloak
echo "2. Verificando conectividad a Keycloak..."
if curl -s http://localhost:8180/realms/platform/.well-known/openid-configuration > /dev/null; then
    echo -e "${GREEN}✓${NC} Keycloak responde en http://localhost:8180"
else
    echo -e "${RED}✗${NC} Keycloak NO responde en http://localhost:8180"
fi
echo ""

# Verificar conectividad a Grafana
echo "3. Verificando conectividad a Grafana..."
if curl -s http://localhost:3000 > /dev/null; then
    echo -e "${GREEN}✓${NC} Grafana responde en http://localhost:3000"
else
    echo -e "${RED}✗${NC} Grafana NO responde en http://localhost:3000"
fi
echo ""

# Mostrar información de configuración de Keycloak
echo "4. Información de configuración de Keycloak (realm platform):"
echo "   Endpoint de configuración OpenID:"
echo "   http://localhost:8180/realms/platform/.well-known/openid-configuration"
echo ""

# Obtener información del cliente Grafana en Keycloak
echo "5. Verificando endpoints de OAuth2..."
KEYCLOAK_CONFIG=$(curl -s http://localhost:8180/realms/platform/.well-known/openid-configuration)
if [ ! -z "$KEYCLOAK_CONFIG" ]; then
    echo "   Authorization endpoint:"
    echo "   $(echo $KEYCLOAK_CONFIG | grep -o '"authorization_endpoint":"[^"]*"' | cut -d'"' -f4)"
    echo ""
    echo "   Token endpoint:"
    echo "   $(echo $KEYCLOAK_CONFIG | grep -o '"token_endpoint":"[^"]*"' | cut -d'"' -f4)"
    echo ""
    echo "   Userinfo endpoint:"
    echo "   $(echo $KEYCLOAK_CONFIG | grep -o '"userinfo_endpoint":"[^"]*"' | cut -d'"' -f4)"
else
    echo -e "   ${RED}No se pudo obtener la configuración de Keycloak${NC}"
fi
echo ""

# Verificar logs de Grafana
echo "6. Últimas líneas de logs de Grafana relacionadas con OAuth:"
sudo docker logs grafana 2>&1 | grep -i "oauth\|keycloak\|generic" | tail -10
echo ""

echo "=========================================="
echo "URLs de acceso:"
echo "=========================================="
echo "Grafana:  http://localhost:3000 o http://grafana.localhost"
echo "Keycloak: http://localhost:8180 o http://keycloak.localhost"
echo ""
echo "Credenciales de Keycloak:"
echo "Usuario: admin"
echo "Contraseña: admin123"
echo ""
echo "Para crear usuarios de prueba en Keycloak:"
echo "1. Accede a http://localhost:8180"
echo "2. Inicia sesión con admin/admin123"
echo "3. Ve a 'platform' realm"
echo "4. Ve a Users > Add user"
echo "5. Crea un usuario y asigna el rol 'admin' o 'user'"
echo ""

