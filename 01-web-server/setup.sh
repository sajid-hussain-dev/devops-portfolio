#!/usr/bin/env bash
# Run on an Ubuntu VM: sudo ./setup.sh
set -euo pipefail
cd "$(dirname "$0")"
apt-get update
apt-get install -y nginx ufw
cp index.html /var/www/html/index.html
ufw allow OpenSSH
ufw allow 'Nginx HTTP'
ufw --force enable
systemctl enable --now nginx
curl -fsS http://localhost >/dev/null && echo "Web server is running"
