#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT4 UPLOAD SERVER"
echo "================================================"

apt update && apt install -y python3 python3-pip
pip3 install flask

# Stop existing upload server
docker stop essiem-upload-mt4 2>/dev/null || true
docker rm essiem-upload-mt4 2>/dev/null || true

# Run upload server
docker run -d \
    --name essiem-upload-mt4 \
    --restart unless-stopped \
    -p 8080:8080 \
    -v /opt/essiem-uploads:/uploads \
    -v /var/run/docker.sock:/var/run/docker.sock \
    essiem1/essiem-ea-upload-server:latest

sleep 5

IP_ADDRESS=$(hostname -I | awk '{print $1}')
echo ""
echo "✅ UPLOAD SERVER INSTALLED!"
echo "🌐 Access: http://$IP_ADDRESS:8080"
echo ""
echo "ESSIEM SYSTEMS - MT4 Upload Server Ready 🚀"
