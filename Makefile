.PHONY: help up down restart rebuild logs ps clean health deploy-docker deploy-k8s backup verify

help: ## Muestra esta ayuda
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

up: ## Levanta todos los contenedores
	docker-compose up -d
	@echo "✓ Contenedores levantados"

down: ## Detiene y elimina todos los contenedores
	docker-compose down
	@echo "✓ Contenedores detenidos y eliminados"

restart: down up ## Detiene y vuelve a levantar todos los contenedores
	@echo "✓ Contenedores reiniciados"

rebuild: ## Reconstruye y levanta todos los contenedores
	docker-compose down
	docker-compose build --no-cache
	docker-compose up -d
	@echo "✓ Contenedores reconstruidos y levantados"

logs: ## Muestra los logs de todos los contenedores
	docker-compose logs -f

logs-%: ## Muestra los logs de un contenedor específico (ej: make logs-traefik)
	docker-compose logs -f $*

ps: ## Lista todos los contenedores en ejecución
	docker-compose ps

clean: ## Limpia contenedores, volúmenes y redes
	docker-compose down -v --remove-orphans
	@echo "✓ Limpieza completa realizada"

health: ## Ejecuta el health check
	./health-check.sh

deploy-docker: ## Despliega con Docker Compose
	./deploy-docker.sh

deploy-k8s: ## Despliega en Kubernetes
	./deploy-k8s.sh

backup: ## Crea un backup
	./backup.sh

verify: ## Verifica la instalación
	./verify.sh

stop: ## Detiene todos los contenedores sin eliminarlos
	docker-compose stop
	@echo "✓ Contenedores detenidos"

start: ## Inicia los contenedores detenidos
	docker-compose start
	@echo "✓ Contenedores iniciados"

pull: ## Descarga las últimas imágenes
	docker-compose pull
	@echo "✓ Imágenes actualizadas"

