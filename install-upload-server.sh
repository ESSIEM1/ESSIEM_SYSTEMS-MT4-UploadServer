#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT4 UPLOAD SERVER"
echo "================================================"

apt update && apt install -y curl

# Stop existing upload server
docker stop essiem-upload-mt4 2>/dev/null || true
docker rm essiem-upload-mt4 2>/dev/null || true

# Pull and run the MT4 upload server Docker image
docker run -d \
    --name essiem-upload-mt4 \
    --restart unless-stopped \
    -p 8080:8080 \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v /opt/essiem-uploads:/uploads \
    essiem1/essiem-mt4-upload-server:latest

sleep 5

IP_ADDRESS=$(hostname -I | awk '{print $1}')
echo ""
echo "✅ UPLOAD SERVER INSTALLED!"
echo "🌐 Access: http://$IP_ADDRESS:8080"
echo ""
echo "ESSIEM SYSTEMS - MT4 Upload Server Ready 🚀"
