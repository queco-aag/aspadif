#!/bin/bash

# Script para gestionar los contenedores Docker de la aplicación

function show_help() {
    echo "Uso: $0 [comando]"
    echo ""
    echo "Comandos disponibles:"
    echo "  up         - Levantar todos los servicios"
    echo "  down       - Detener todos los servicios"
    echo "  restart    - Reiniciar todos los servicios"
    echo "  status     - Ver el estado de los servicios"
    echo "  logs       - Ver los logs de todos los servicios"
    echo "  build      - Reconstruir las imágenes y levantar servicios"
    echo "  clean      - Detener y limpiar todos los contenedores e imágenes"
    echo ""
}

function stop_all() {
    echo "Deteniendo servicios de docker-compose.yml..."
    sudo docker-compose down
    echo "Deteniendo servicios de docker-compose-app.yml..."
    sudo docker-compose -f docker-compose-app.yml down
}

function start_app() {
    echo "Levantando servicios de la aplicación..."
    sudo docker-compose -f docker-compose-app.yml up -d
}

function start_infra() {
    echo "Levantando servicios de infraestructura..."
    sudo docker-compose up -d
}

function rebuild_app() {
    echo "Reconstruyendo y levantando servicios de la aplicación..."
    sudo docker-compose -f docker-compose-app.yml up --build -d
}

function show_status() {
    echo "=== Estado de servicios de infraestructura ==="
    sudo docker-compose ps
    echo ""
    echo "=== Estado de servicios de la aplicación ==="
    sudo docker-compose -f docker-compose-app.yml ps
}

function show_logs() {
    if [ -z "$2" ]; then
        echo "Mostrando logs de todos los servicios..."
        sudo docker-compose -f docker-compose-app.yml logs -f
    else
        echo "Mostrando logs de $2..."
        sudo docker-compose -f docker-compose-app.yml logs -f "$2"
    fi
}

function clean_all() {
    echo "Deteniendo todos los contenedores..."
    stop_all
    echo "Eliminando imágenes no utilizadas..."
    sudo docker image prune -f
    echo "Limpieza completada."
}

# Main
case "$1" in
    up)
        start_app
        ;;
    up-infra)
        start_infra
        ;;
    down)
        stop_all
        ;;
    restart)
        stop_all
        start_app
        ;;
    status)
        show_status
        ;;
    logs)
        show_logs "$@"
        ;;
    build)
        rebuild_app
        ;;
    clean)
        clean_all
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        echo "Comando desconocido: $1"
        show_help
        exit 1
        ;;
esac

