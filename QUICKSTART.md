# Infrastructure Services - Guía Rápida

## 🚀 Inicio Rápido

### Levantar todos los servicios:
```bash
cd /home/queco/Workspaces/platform/infraestructure
sudo make up
```

### Detener todos los servicios:
```bash
sudo make down
```

### Reiniciar todos los servicios:
```bash
sudo make restart
```

## 🔧 Solución de Problemas

### Si Traefik tiene errores:
```bash
# Opción 1: Usar script de reparación automática
./fix-traefik.sh

# Opción 2: Ver diagnóstico completo
./diagnostico.sh

# Opción 3: Ver logs en tiempo real
sudo docker logs traefik -f
```

### Ver estado de todos los servicios:
```bash
sudo docker-compose ps
```

### Ver logs de un servicio específico:
```bash
sudo docker logs [nombre-servicio] -f
# Ejemplo: sudo docker logs traefik -f
```

## 🌐 URLs de Acceso

| Servicio | URL | Credenciales |
|----------|-----|--------------|
| Traefik Dashboard | http://localhost:8080 | - |
| Prometheus | http://localhost:9090 | - |
| Grafana | http://localhost:3000 | admin / admin |
| RabbitMQ | http://localhost:15672 | admin / admin123 |
| Jenkins | http://localhost:8081 | - |
| Jira | http://localhost:8083 | - |
| Vault | http://localhost:8200 | token: root |
| Elasticsearch | http://localhost:9200 | - |

## 📋 Comandos Disponibles (Makefile)

```bash
sudo make help          # Ver todos los comandos disponibles
sudo make up            # Levantar servicios
sudo make down          # Detener servicios
sudo make restart       # Reiniciar servicios
sudo make rebuild       # Reconstruir y levantar
sudo make logs          # Ver logs de todos los servicios
sudo make logs-traefik  # Ver logs de un servicio específico
sudo make ps            # Listar contenedores
sudo make clean         # Limpieza completa (incluye volúmenes)
sudo make health        # Health check
```

## 📦 Backup

### Crear backup:
```bash
./backup.sh
```

Los backups se guardan en `./backups/`

## 🔍 Health Check

### Ejecutar verificación de salud:
```bash
./health-check.sh
```

### Ejecutar diagnóstico completo:
```bash
./diagnostico.sh
```

## 📝 Notas Importantes

1. **Puerto 8082**: Está ocupado por `cadvisor` (contenedor externo). Jira usa el puerto **8083**.

2. **Kafka**: Puede tardar en iniciar debido a la dependencia con Zookeeper.

3. **Permisos Docker**: Si no quieres usar `sudo`:
   ```bash
   sudo usermod -aG docker $USER
   # Cierra sesión y vuelve a entrar
   ```

4. **Archivos de configuración importantes**:
   - `config/traefik/traefik.toml`
   - `config/prometheus/prometheus.yml`
   - `config/hazelcast/hazelcast.xml`
   - `config/grafana/provisioning/`

## 🆘 Solución de Problemas Comunes

### Problema: Puerto ya en uso
```bash
# Ver qué está usando el puerto
sudo lsof -i :[número-puerto]

# Detener todos los contenedores
sudo docker-compose down
```

### Problema: Contenedores no inician
```bash
# Ver logs
sudo docker-compose logs [servicio]

# Reiniciar servicio específico
sudo docker-compose restart [servicio]

# Recrear servicio
sudo docker-compose up -d --force-recreate [servicio]
```

### Problema: Red Docker no funciona
```bash
# Listar redes
sudo docker network ls

# Recrear red
sudo docker network rm common_common-network
sudo docker-compose up -d
```

## 📚 Más Información

Para información detallada sobre la solución aplicada a Traefik, consulta:
- `SOLUCION_TRAEFIK.md`

## 🔄 Actualización

Para actualizar las imágenes:
```bash
sudo make pull
sudo make restart
```

