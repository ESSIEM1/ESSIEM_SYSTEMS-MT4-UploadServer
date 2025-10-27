#!/bin/bash
echo "ESSIEM SYSTEMS - Combined MT4 Server + Upload Server Installer"
echo "=============================================================="

# Update system
apt update && apt upgrade -y && apt install curl sudo -y

# Install MT4 Server
echo "📦 Installing MT4 Server..."
curl -s https://raw.githubusercontent.com/ESSIEM1/ESSIEM_SYSTEMS-MT4-Server/main/one-line-install-essiem-mt4.sh | bash

# Wait longer for MT4 to start properly
sleep 30

# Install Upload Server
echo "📦 Installing Upload Server..."
curl -s https://raw.githubusercontent.com/ESSIEM1/ESSIEM_SYSTEMS-MT4-UploadServer/main/install-upload-server.sh | bash

IP_ADDRESS=$(hostname -I | awk '{print $1}')

echo ""
echo "🎉 COMBINED INSTALLATION COMPLETE!"
echo "=================================="
echo "🌐 MT4 VNC: https://$IP_ADDRESS:6080/vnc.html"
echo "📤 Upload Server: http://$IP_ADDRESS:8080"
echo "🔑 VNC Password: essiem123"
echo ""
echo "If MT4 shows blue screen, wait 2-3 minutes for installation to complete"
echo "ESSIEM SYSTEMS - MT4 Trading Ecosystem Ready 🚀"
