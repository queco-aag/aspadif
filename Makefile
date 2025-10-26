.PHONY: help up down ps logs health backup init

help: ## Muestra ayuda
	@echo "Comandos disponibles:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

up: ## Inicia todos los servicios
	docker-compose up -d

down: ## Detiene todos los servicios
	docker-compose down

down-volumes: ## Detiene y elimina volúmenes
	docker-compose down -v

ps: ## Estado de servicios
	docker-compose ps

logs: ## Ver logs
	docker-compose logs -f

up-db: ## Solo bases de datos
	docker-compose up -d postgresql mongodb

up-messaging: ## Solo mensajería
	docker-compose up -d zookeeper kafka rabbitmq

up-monitoring: ## Solo monitoreo
	docker-compose up -d prometheus grafana node-exporter cadvisor

health: ## Verificar salud
	@chmod +x health-check.sh
	./health-check.sh

backup: ## Backup de datos
	@chmod +x backup.sh
	./backup.sh

init: ## Inicializar entorno
	@cp .env.example .env 2>/dev/null || true
	@mkdir -p config/{hazelcast,prometheus,traefik,grafana/provisioning/{datasources,dashboards}} backups logs
	@chmod +x *.sh
	@echo "✓ Entorno inicializado"

k8s-deploy: ## Desplegar en Kubernetes
	@chmod +x deploy-k8s.sh
	./deploy-k8s.sh

k8s-status: ## Estado en Kubernetes
	kubectl get all -n platform

open-grafana: ## Abrir Grafana
	@xdg-open http://localhost:3000 2>/dev/null || open http://localhost:3000 || echo "http://localhost:3000"

open-jenkins: ## Abrir Jenkins
	@xdg-open http://localhost:8080 2>/dev/null || open http://localhost:8080 || echo "http://localhost:8080"

info: ## Información de la plataforma
	@echo "URLs:"
	@echo "  Jenkins:    http://localhost:8080"
	@echo "  Jira:       http://localhost:8081"
	@echo "  Grafana:    http://localhost:3000"
	@echo "  Prometheus: http://localhost:9090"
	@echo "  Vault:      http://localhost:8200"

