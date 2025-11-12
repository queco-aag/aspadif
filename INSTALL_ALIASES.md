# Instalación de Aliases

Para facilitar el uso de los comandos, puedes instalar los aliases en tu shell.

## Instalación

Añade esta línea al final de tu archivo `~/.bashrc` (ajusta la ruta al directorio donde clonaste el repositorio):

```bash
source /home/queco/Workspaces/platform/infraestructure/aliases.sh
```

### Hacerlo automáticamente:

```bash
echo "source /home/queco/Workspaces/platform/infraestructure/aliases.sh" >> ~/.bashrc
source ~/.bashrc
```

## Aliases Disponibles

Después de la instalación, podrás usar estos comandos desde cualquier directorio:

### Navegación
- `common` - Ir al directorio del proyecto

### Gestión de servicios
- `common-up` - Levantar todos los servicios
- `common-down` - Detener todos los servicios
- `common-restart` - Reiniciar todos los servicios
- `common-ps` - Ver estado de contenedores
- `common-logs` - Ver logs de todos los servicios

### Diagnóstico
- `common-health` - Health check
- `common-diag` - Diagnóstico completo
- `common-fix` - Reparar Traefik

### Servicios específicos
- `traefik-logs` - Ver logs de Traefik
- `traefik-restart` - Reiniciar Traefik
- `prometheus-logs` - Ver logs de Prometheus
- `grafana-logs` - Ver logs de Grafana

### Funciones
- `common-log [servicio]` - Ver logs de cualquier servicio
  - Ejemplo: `common-log traefik`
  
- `common-restart-service [servicio]` - Reiniciar cualquier servicio
  - Ejemplo: `common-restart-service prometheus`

## Ver todos los aliases

```bash
alias | grep common
```

## Desinstalar

Si quieres eliminar los aliases, simplemente comenta o elimina la línea en `~/.bashrc`:

```bash
# source /home/queco/Workspaces/platform/infraestructure/aliases.sh
```

Y recarga tu shell:

```bash
source ~/.bashrc
```

