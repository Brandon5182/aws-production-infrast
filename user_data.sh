#!/bin/bash
mkdir -p /opt/production-app
echo "Welcome to Brandon's AWS Production Infrastructure" > /opt/production-app/index.html

cat <<'EOF' > /etc/systemd/system/production-app.service
[Unit]
Description=Production Python Web Server
After=network.target

[Service]
Type=simple
ExecStart=/usr/bin/python3 -m http.server 80 --directory /opt/production-app
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable production-app.service
systemctl start production-app.service