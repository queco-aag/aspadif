# 📚 Índice de Documentación y Scripts - Proyecto Infrastructure

## 📖 Documentación

### Principal
- **RESUMEN_SOLUCION.txt** - Resumen rápido de todo (¡EMPEZAR AQUÍ!)
- **QUICKSTART.md** - Guía rápida de inicio
- **SOLUCION_TRAEFIK.md** - Solución detallada del problema de Traefik
- **README.md** - Documentación general del proyecto
- **INSTALL_ALIASES.md** - Cómo instalar aliases útiles

### Adicional
- **ARCHITECTURE.md** - Arquitectura del sistema
- **PROJECT_SUMMARY.md** - Resumen del proyecto
- **TROUBLESHOOTING.md** - Solución de problemas
- **ESTE_ARCHIVO (INDEX.md)** - Este índice

## 🛠️ Scripts de Gestión

### Despliegue
- **deploy-docker.sh** - Despliega todos los servicios con Docker Compose
  ```bash
  ./deploy-docker.sh
  ```

- **deploy-k8s.sh** - Despliega en Kubernetes
  ```bash
  ./deploy-k8s.sh
  ```

### Verificación y Diagnóstico
- **health-check.sh** - Verifica el estado de todos los servicios
  ```bash
  ./health-check.sh
  ```

- **diagnostico.sh** - Diagnóstico completo del sistema
  ```bash
  ./diagnostico.sh
  ```

- **verify-config.sh** - Verifica archivos de configuración
  ```bash
  ./verify-config.sh
  ```

- **verify.sh** - Verificación general
  ```bash
  ./verify.sh
  ```

### Reparación
- **fix-traefik.sh** - Repara automáticamente Traefik
  ```bash
  ./fix-traefik.sh
  ```

### Backup
- **backup.sh** - Crea backup de volúmenes Docker
  ```bash
  ./backup.sh
  ```

## ⚙️ Archivos de Configuración

### Docker
- **docker-compose.yml** - Definición de todos los servicios
- **Makefile** - Comandos make para gestión rápida

### Traefik
- **config/traefik/traefik.toml** - Configuración de Traefik

### Prometheus
- **config/prometheus/prometheus.yml** - Configuración de Prometheus

### Grafana
- **config/grafana/provisioning/datasources/datasources.yml** - Datasources
- **config/grafana/provisioning/dashboards/dashboard.yml** - Dashboards

### Hazelcast
- **config/hazelcast/hazelcast.xml** - Configuración de Hazelcast

### Aliases
- **aliases.sh** - Aliases útiles para la terminal

## 🎯 Comandos Make Disponibles

```bash
make help          # Ver todos los comandos
make up            # Levantar servicios
make down          # Detener servicios
make restart       # Reiniciar servicios
make rebuild       # Reconstruir y levantar
make logs          # Ver logs
make logs-traefik  # Ver logs de Traefik
make ps            # Listar contenedores
make clean         # Limpieza completa
make health        # Health check
make backup        # Crear backup
```

## 🚀 Flujo de Trabajo Recomendado

### Primera vez / Inicio
1. Lee **RESUMEN_SOLUCION.txt** o **QUICKSTART.md**
2. Verifica configuración: `./verify-config.sh`
3. Levanta servicios: `sudo make up`
4. Verifica salud: `./health-check.sh`

### Uso diario
```bash
# Levantar
sudo make up

# Ver estado
sudo docker-compose ps

# Ver logs
sudo make logs
```

### Si hay problemas
1. Ver diagnóstico: `./diagnostico.sh`
2. Si es Traefik: `./fix-traefik.sh`
3. Ver logs específicos: `sudo docker logs [servicio] -f`
4. Reiniciar: `sudo make restart`

### Antes de cambios importantes
```bash
./backup.sh
```

## 📁 Estructura de Directorios

```
infraestructure/
├── config/                     # Configuraciones
│   ├── traefik/
│   ├── prometheus/
│   ├── hazelcast/
│   └── grafana/
├── logs/                       # Logs de servicios
├── backups/                    # Backups
├── k8s/                        # Manifiestos de Kubernetes
├── scripts/                    # Scripts de splitting
├── *.sh                        # Scripts de gestión
├── *.md                        # Documentación
├── docker-compose.yml          # Definición de servicios
├── Makefile                    # Comandos make
└── aliases.sh                  # Aliases útiles
```

## 🌐 URLs de Servicios

| Servicio | URL | Puerto |
|----------|-----|--------|
| Traefik Dashboard | http://localhost:8080 | 8080 |
| Prometheus | http://localhost:9090 | 9090 |
| Grafana | http://localhost:3000 | 3000 |
| RabbitMQ | http://localhost:15672 | 15672 |
| Jenkins | http://localhost:8081 | 8081 |
| Jira | http://localhost:8083 | 8083 |
| Vault | http://localhost:8200 | 8200 |
| Elasticsearch | http://localhost:9200 | 9200 |

## 🔑 Credenciales Predeterminadas

- **Grafana**: admin / admin
- **RabbitMQ**: admin / admin123
- **Vault**: token = root
- **PostgreSQL**: admin / admin123
- **MongoDB**: admin / admin123

## ⚡ Tips Rápidos

### Evitar usar sudo
```bash
sudo usermod -aG docker $USER
# Cerrar sesión y volver a entrar
```

### Instalar aliases
```bash
echo "source /home/queco/Workspaces/platform/infraestructure/aliases.sh" >> ~/.bashrc
source ~/.bashrc
```

### Ver logs en tiempo real
```bash
sudo docker logs [servicio] -f
```

### Reiniciar un solo servicio
```bash
sudo docker-compose restart [servicio]
```

### Limpiar todo y empezar de nuevo
```bash
sudo make clean
sudo make up
```

## 📞 Solución de Problemas Rápida

| Problema | Solución |
|----------|----------|
| Traefik con error | `./fix-traefik.sh` |
| Puerto ocupado | Ver RESUMEN_SOLUCION.txt sección PUERTOS |
| Contenedor no inicia | `sudo docker logs [servicio]` |
| Red no funciona | `sudo make down && sudo make up` |
| Config incorrecta | `./verify-config.sh` |

---

**Última actualización**: 2025-10-27
**Versión**: 1.0

Para más información, consulta RESUMEN_SOLUCION.txt o QUICKSTART.md

