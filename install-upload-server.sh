#!/bin/bash
echo "================================================"
echo "   ESSIEM SYSTEMS - MT4 UPLOAD SERVER"
echo "================================================"

apt update && apt install -y python3 python3-pip

# Stop existing upload server
docker stop essiem-upload-mt4 2>/dev/null || true
docker rm essiem-upload-mt4 2>/dev/null || true

# Install Flask using apt (not pip) to avoid externally-managed error
apt install -y python3-flask

# Run upload server directly (no Docker) since we have issues with the image
cd /opt
mkdir -p essiem-uploads
python3 /opt/ESSIEM_SYSTEMS-MT4-UploadServer/ea_upload_server_mt4.py &

sleep 5

IP_ADDRESS=$(hostname -I | awk '{print $1}')
echo ""
echo "✅ UPLOAD SERVER INSTALLED!"
echo "🌐 Access: http://$IP_ADDRESS:8080"
echo ""
echo "ESSIEM SYSTEMS - MT4 Upload Server Ready 🚀"
