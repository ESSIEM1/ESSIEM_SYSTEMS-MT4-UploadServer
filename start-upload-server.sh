#!/bin/bash
echo "Starting ESSIEM SYSTEMS MT4 Upload Server..."
docker run -d \
    --name essiem-upload-mt4 \
    --restart unless-stopped \
    -p 8080:8080 \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v /opt/essiem-uploads:/uploads \
    essiem1/essiem-mt4-upload-server:latest

echo "Upload server started on port 8080"
echo "Access at: http://your-server-ip:8080"
