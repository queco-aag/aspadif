# Aliases útiles para el proyecto Common
# Para usar estos aliases, añade este contenido a tu ~/.bashrc:
# source /home/queco/Workspaces/Common/Common/aliases.sh

# Alias para cambiar al directorio del proyecto
alias common='cd /home/queco/Workspaces/Common/Common'

# Alias para comandos frecuentes (requieren estar en el directorio del proyecto)
alias common-up='cd /home/queco/Workspaces/Common/Common && sudo make up'
alias common-down='cd /home/queco/Workspaces/Common/Common && sudo make down'
alias common-restart='cd /home/queco/Workspaces/Common/Common && sudo make restart'
alias common-logs='cd /home/queco/Workspaces/Common/Common && sudo make logs'
alias common-ps='cd /home/queco/Workspaces/Common/Common && sudo docker-compose ps'
alias common-health='cd /home/queco/Workspaces/Common/Common && ./health-check.sh'
alias common-diag='cd /home/queco/Workspaces/Common/Common && ./diagnostico.sh'
alias common-fix='cd /home/queco/Workspaces/Common/Common && ./fix-traefik.sh'

# Alias para servicios específicos
alias traefik-logs='sudo docker logs traefik -f'
alias traefik-restart='cd /home/queco/Workspaces/Common/Common && sudo docker-compose restart traefik'
alias prometheus-logs='sudo docker logs prometheus -f'
alias grafana-logs='sudo docker logs grafana -f'

# Función para ver logs de cualquier servicio
common-log() {
    if [ -z "$1" ]; then
        echo "Uso: common-log <nombre-servicio>"
        echo "Ejemplo: common-log traefik"
    else
        sudo docker logs "$1" -f
    fi
}

# Función para reiniciar cualquier servicio
common-restart-service() {
    if [ -z "$1" ]; then
        echo "Uso: common-restart-service <nombre-servicio>"
        echo "Ejemplo: common-restart-service traefik"
    else
        cd /home/queco/Workspaces/Common/Common && sudo docker-compose restart "$1"
    fi
}

echo "✅ Aliases de Common cargados"
echo "   Comandos disponibles: common, common-up, common-down, common-restart, common-logs, etc."
echo "   Usa 'alias | grep common' para ver todos los aliases"

