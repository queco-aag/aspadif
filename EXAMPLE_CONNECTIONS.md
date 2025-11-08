# Example: Connecting Sports Management System to Infrastructure

This document shows example configurations for connecting the Sports Management System to Infrastructure services after the repository split.

## Scenario 1: Same Docker Host (Shared Network)

Both infrastructure and application running on the same Docker host, sharing a network.

### Infrastructure Repository - docker-compose.yml

```yaml
version: '3.8'

networks:
  infrastructure-network:
    name: infrastructure_common-network
    driver: bridge

services:
  postgresql:
    image: postgres:15
    container_name: infrastructure-postgresql
    networks:
      - infrastructure-network
    ports:
      - "5432:5432"
    environment:
      - POSTGRES_USER=admin
      - POSTGRES_PASSWORD=admin123
    # ... rest of config

  kafka:
    image: confluentinc/cp-kafka:latest
    container_name: infrastructure-kafka
    networks:
      - infrastructure-network
    ports:
      - "9092:9092"
    # ... rest of config

  # ... other infrastructure services
```

### Sports Management Repository - docker-compose.yml

```yaml
version: '3.8'

networks:
  sportsclub-network:
    driver: bridge
  infrastructure-network:
    external: true
    name: infrastructure_common-network

services:
  discovery-service:
    build: ./backend/discovery-service
    container_name: sportsclub-discovery
    networks:
      - sportsclub-network
    ports:
      - "8761:8761"

  person-service:
    build: ./backend/person-service
    container_name: sportsclub-person
    networks:
      - sportsclub-network
      - infrastructure-network  # Connect to infrastructure network
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://infrastructure-postgresql:5432/sportsclub_person
      - SPRING_DATASOURCE_USERNAME=admin
      - SPRING_DATASOURCE_PASSWORD=admin123
      - EUREKA_CLIENT_SERVICEURL_DEFAULTZONE=http://discovery-service:8761/eureka/
    depends_on:
      - discovery-service

  # ... other services also connect to infrastructure-network
```

---

## Scenario 2: Different Docker Hosts

Infrastructure and application on different physical/virtual hosts.

### Infrastructure Host Configuration

**Infrastructure repository on host: 192.168.1.100**

Expose necessary ports and ensure firewall allows connections:
- PostgreSQL: 5432
- Kafka: 9092
- MongoDB: 27017 (if needed)
- Vault: 8200 (if needed)

### Application Host Configuration

**Sports Management System on host: 192.168.1.101**

Update docker-compose.yml to use external host addresses:

```yaml
version: '3.8'

networks:
  sportsclub-network:
    driver: bridge

services:
  person-service:
    build: ./backend/person-service
    networks:
      - sportsclub-network
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://192.168.1.100:5432/sportsclub_person
      - SPRING_DATASOURCE_USERNAME=admin
      - SPRING_DATASOURCE_PASSWORD=admin123
      - KAFKA_BOOTSTRAP_SERVERS=192.168.1.100:9092

  # ... other services use 192.168.1.100 for infrastructure connections
```

### Using Environment Variables

Create `.env` file in sports management repository:

```bash
# Infrastructure Host
INFRASTRUCTURE_HOST=192.168.1.100

# PostgreSQL
POSTGRES_HOST=${INFRASTRUCTURE_HOST}
POSTGRES_PORT=5432
POSTGRES_USER=admin
POSTGRES_PASSWORD=admin123

# Kafka
KAFKA_HOST=${INFRASTRUCTURE_HOST}
KAFKA_PORT=9092
KAFKA_BOOTSTRAP_SERVERS=${KAFKA_HOST}:${KAFKA_PORT}

# MongoDB (if used)
MONGODB_HOST=${INFRASTRUCTURE_HOST}
MONGODB_PORT=27017

# Vault (if used)
VAULT_HOST=${INFRASTRUCTURE_HOST}
VAULT_PORT=8200
```

Then in docker-compose.yml:

```yaml
services:
  person-service:
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://${POSTGRES_HOST}:${POSTGRES_PORT}/sportsclub_person
      - SPRING_DATASOURCE_USERNAME=${POSTGRES_USER}
      - SPRING_DATASOURCE_PASSWORD=${POSTGRES_PASSWORD}
```

---

## Scenario 3: Kubernetes Deployment

Both systems deployed to Kubernetes, different namespaces.

### Infrastructure Namespace

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: infrastructure
```

Deploy infrastructure services in `infrastructure` namespace:

```yaml
apiVersion: v1
kind: Service
metadata:
  name: postgresql
  namespace: infrastructure
spec:
  selector:
    app: postgresql
  ports:
    - port: 5432
      targetPort: 5432
  type: ClusterIP
```

### Application Namespace

```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: sportsclub
```

Deploy application services in `sportsclub` namespace:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: person-service
  namespace: sportsclub
spec:
  template:
    spec:
      containers:
      - name: person-service
        image: person-service:latest
        env:
        - name: SPRING_DATASOURCE_URL
          value: "jdbc:postgresql://postgresql.infrastructure.svc.cluster.local:5432/sportsclub_person"
        - name: KAFKA_BOOTSTRAP_SERVERS
          value: "kafka.infrastructure.svc.cluster.local:9092"
```

Note the service address format: `<service-name>.<namespace>.svc.cluster.local`

---

## Scenario 4: Cloud Managed Services

Using cloud provider managed services for infrastructure.

### Using AWS RDS and MSK

```yaml
services:
  person-service:
    environment:
      # AWS RDS PostgreSQL
      - SPRING_DATASOURCE_URL=jdbc:postgresql://mydb.abc123.us-east-1.rds.amazonaws.com:5432/sportsclub_person
      - SPRING_DATASOURCE_USERNAME=${AWS_RDS_USERNAME}
      - SPRING_DATASOURCE_PASSWORD=${AWS_RDS_PASSWORD}
      
      # AWS MSK (Managed Kafka)
      - KAFKA_BOOTSTRAP_SERVERS=b-1.mycluster.abc123.kafka.us-east-1.amazonaws.com:9092,b-2.mycluster.abc123.kafka.us-east-1.amazonaws.com:9092
```

---

## Scenario 5: Development with Local Infrastructure, Production External

### Development (docker-compose.yml)

```yaml
services:
  person-service:
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://postgresql:5432/sportsclub_person
    networks:
      - infrastructure-network
```

### Production (docker-compose.prod.yml)

```yaml
services:
  person-service:
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://prod-db.example.com:5432/sportsclub_person
      - KAFKA_BOOTSTRAP_SERVERS=prod-kafka.example.com:9092
```

Run with:
```bash
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up
```

---

## Connection Testing

### Test PostgreSQL Connection

```bash
# From application container
docker exec -it sportsclub-person bash
psql -h <postgres-host> -p 5432 -U admin -d postgres
```

### Test Kafka Connection

```bash
# List topics
docker exec -it <kafka-container> kafka-topics --list --bootstrap-server localhost:9092

# Test from application
docker exec -it sportsclub-person bash
curl <kafka-host>:9092
```

### Test Service Discovery

```bash
# Check Eureka dashboard
curl http://localhost:8761/eureka/apps

# Or open in browser
open http://localhost:8761
```

---

## Security Considerations

### Use Secrets Management

**Don't hardcode credentials!**

#### Using Docker Secrets

```yaml
services:
  person-service:
    secrets:
      - db_password
    environment:
      - SPRING_DATASOURCE_PASSWORD_FILE=/run/secrets/db_password

secrets:
  db_password:
    file: ./secrets/db_password.txt
```

#### Using Vault

```yaml
services:
  person-service:
    environment:
      - VAULT_ADDR=http://vault:8200
      - VAULT_TOKEN=${VAULT_TOKEN}
      - SPRING_CLOUD_VAULT_ENABLED=true
```

### Network Security

#### Restrict Network Access

```yaml
# Only allow specific containers to access infrastructure
services:
  person-service:
    networks:
      - sportsclub-network
      - infrastructure-network

  frontend:
    networks:
      - sportsclub-network  # Frontend doesn't need infrastructure access
```

#### Use TLS

For production, enable TLS:

```yaml
services:
  person-service:
    environment:
      - SPRING_DATASOURCE_URL=jdbc:postgresql://db-host:5432/db?ssl=true&sslmode=require
```

---

## Troubleshooting

### Can't Connect to PostgreSQL

```bash
# 1. Verify PostgreSQL is running
docker ps | grep postgres

# 2. Check if port is accessible
telnet <postgres-host> 5432

# 3. Check network connectivity
docker network inspect infrastructure_common-network

# 4. Verify from application container
docker exec -it sportsclub-person ping infrastructure-postgresql
```

### Services Not Registering with Eureka

```bash
# 1. Check Eureka is running
curl http://localhost:8761/actuator/health

# 2. Verify environment variable
docker exec sportsclub-person env | grep EUREKA

# 3. Check application logs
docker logs sportsclub-person | grep -i eureka
```

### DNS Resolution Issues

```bash
# 1. Check Docker DNS
docker exec sportsclub-person cat /etc/resolv.conf

# 2. Test resolution
docker exec sportsclub-person nslookup infrastructure-postgresql

# 3. Try IP instead of hostname
# Update to use IP address if DNS fails
```

---

## Best Practices

1. **Use DNS names** instead of IP addresses when possible
2. **Externalize configuration** using environment variables or config files
3. **Use secrets management** for credentials (Vault, Docker secrets, K8s secrets)
4. **Test connectivity** before deploying applications
5. **Document** infrastructure requirements in application README
6. **Version control** your connection configurations
7. **Monitor** inter-service communication
8. **Implement retry logic** for transient connection failures
9. **Use health checks** to verify connectivity
10. **Keep credentials** out of version control

---

## Next Steps

1. Choose the appropriate scenario for your deployment
2. Update docker-compose.yml or Kubernetes manifests accordingly
3. Create .env files with appropriate values
4. Test connectivity between systems
5. Deploy and monitor
6. Document your specific configuration for your team
