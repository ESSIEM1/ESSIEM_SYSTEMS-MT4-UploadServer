#!/bin/bash

case "$1" in
    start)
        echo "Starting ESSIEM SYSTEMS MT5 Upload Server..."
        docker run -d \
            --name essiem-upload \
            --restart unless-stopped \
            -p 8080:8080 \
            -v /var/run/docker.sock:/var/run/docker.sock \
            -v /opt/essiem-uploads:/uploads \
            essiem1/essiem-ea-upload-server:latest
        echo "Upload server started on port 8080"
        ;;
    stop)
        echo "Stopping upload server..."
        docker stop essiem-upload
        echo "Stopped"
        ;;
    restart)
        echo "Restarting upload server..."
        docker restart essiem-upload
        echo "Restarted"
        ;;
    status)
        docker ps | grep essiem-upload
        ;;
    logs)
        docker logs essiem-upload
        ;;
    update)
        echo "Updating upload server..."
        docker stop essiem-upload
        docker rm essiem-upload
        docker build -t essiem1/essiem-ea-upload-server:latest -f Dockerfile-ea-upload .
        docker run -d \
            --name essiem-upload \
            --restart unless-stopped \
            -p 8080:8080 \
            -v /var/run/docker.sock:/var/run/docker.sock \
            -v /opt/essiem-uploads:/uploads \
            essiem1/essiem-ea-upload-server:latest
        echo "Upload server updated and restarted"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status|logs|update}"
        echo ""
        echo "Current server status:"
        docker ps | grep essiem-upload || echo "Not running"
        exit 1
        ;;
esac
