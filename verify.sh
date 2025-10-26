#!/bin/bash
# Script de verificación de la plataforma
# Verifica que todos los archivos necesarios existen

echo "🔍 Verificando plataforma..."
echo ""

errors=0

# Verificar archivos principales
files=(
    "docker-compose.yml"
    "Makefile"
    "README.md"
    ".env.example"
    "deploy-docker.sh"
    "deploy-k8s.sh"
    "health-check.sh"
    "backup.sh"
)

echo "📄 Archivos principales:"
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "  ✓ $file"
    else
        echo "  ✗ $file - FALTA"
        ((errors++))
    fi
done

# Verificar configuraciones
echo ""
echo "⚙️  Archivos de configuración:"
configs=(
    "config/prometheus/prometheus.yml"
    "config/grafana/provisioning/datasources/datasources.yml"
    "config/hazelcast/hazelcast.xml"
    "config/traefik/traefik.toml"
)

for config in "${configs[@]}"; do
    if [ -f "$config" ]; then
        echo "  ✓ $config"
    else
        echo "  ✗ $config - FALTA"
        ((errors++))
    fi
done

# Verificar manifiestos K8s
echo ""
echo "☸️  Manifiestos Kubernetes:"
k8s_files=(
    "k8s/namespace.yaml"
    "k8s/postgresql.yaml"
    "k8s/mongodb.yaml"
    "k8s/kafka.yaml"
    "k8s/rabbitmq.yaml"
    "k8s/elasticsearch.yaml"
    "k8s/hazelcast.yaml"
    "k8s/jenkins.yaml"
    "k8s/jira.yaml"
    "k8s/vault.yaml"
    "k8s/traefik.yaml"
    "k8s/prometheus.yaml"
    "k8s/grafana.yaml"
)

for k8s_file in "${k8s_files[@]}"; do
    if [ -f "$k8s_file" ]; then
        echo "  ✓ $k8s_file"
    else
        echo "  ✗ $k8s_file - FALTA"
        ((errors++))
    fi
done

# Verificar documentación
echo ""
echo "📚 Documentación:"
docs=(
    "README.md"
    "QUICKSTART.md"
    "ARCHITECTURE.md"
    "TROUBLESHOOTING.md"
    "PROJECT_SUMMARY.md"
)

for doc in "${docs[@]}"; do
    if [ -f "$doc" ]; then
        lines=$(wc -l < "$doc")
        echo "  ✓ $doc ($lines líneas)"
    else
        echo "  ✗ $doc - FALTA"
        ((errors++))
    fi
done

# Verificar permisos de ejecución
echo ""
echo "🔐 Permisos de scripts:"
scripts=(
    "deploy-docker.sh"
    "deploy-k8s.sh"
    "health-check.sh"
    "backup.sh"
)

for script in "${scripts[@]}"; do
    if [ -x "$script" ]; then
        echo "  ✓ $script (ejecutable)"
    else
        echo "  ⚠ $script (no ejecutable - ejecuta: chmod +x $script)"
    fi
done

# Resumen
echo ""
echo "═══════════════════════════════════"
if [ $errors -eq 0 ]; then
    echo "✅ Verificación completada exitosamente"
    echo "   Todos los archivos están presentes"
    echo ""
    echo "🚀 Próximos pasos:"
    echo "   1. make init     # Inicializar entorno"
    echo "   2. make up       # Iniciar servicios"
    echo "   3. make health   # Verificar salud"
else
    echo "❌ Se encontraron $errors errores"
    echo "   Revisa los archivos faltantes arriba"
fi
echo "═══════════════════════════════════"

exit $errors

