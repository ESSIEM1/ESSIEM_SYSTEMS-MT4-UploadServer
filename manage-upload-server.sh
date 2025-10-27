#!/bin/bash

case "$1" in
    start)
        echo "Starting ESSIEM SYSTEMS MT4 Upload Server..."
        docker run -d \
            --name essiem-upload-mt4 \
            --restart unless-stopped \
            -p 8080:8080 \
            -v /var/run/docker.sock:/var/run/docker.sock \
            -v /opt/essiem-uploads:/uploads \
            essiem1/essiem-mt4-upload-server:latest
        echo "Upload server started on port 8080"
        ;;
    stop)
        echo "Stopping upload server..."
        docker stop essiem-upload-mt4
        echo "Stopped"
        ;;
    restart)
        echo "Restarting upload server..."
        docker restart essiem-upload-mt4
        echo "Restarted"
        ;;
    status)
        docker ps | grep essiem-upload-mt4
        ;;
    logs)
        docker logs essiem-upload-mt4
        ;;
    update)
        echo "Updating upload server..."
        docker stop essiem-upload-mt4
        docker rm essiem-upload-mt4
        docker pull essiem1/essiem-mt4-upload-server:latest
        docker run -d \
            --name essiem-upload-mt4 \
            --restart unless-stopped \
            -p 8080:8080 \
            -v /var/run/docker.sock:/var/run/docker.sock \
            -v /opt/essiem-uploads:/uploads \
            essiem1/essiem-mt4-upload-server:latest
        echo "Upload server updated and restarted"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status|logs|update}"
        echo ""
        echo "Current server status:"
        docker ps | grep essiem-upload-mt4 || echo "Not running"
        exit 1
        ;;
esac
