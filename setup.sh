#!/bin/bash

# Setup script - Installs and configures Netdata on a fresh Ubuntu 22.04 server

set -e  # Stop on error

echo "📦 Installing Netdata..."
bash <(curl -Ss https://get.netdata.cloud/kickstart.sh) --non-interactive

echo "⚙️ Configuring Nginx monitoring..."
sudo tee /etc/netdata/go.d/nginx.conf > /dev/null <<EOF
jobs:
  - name: local
    url: http://127.0.0.1/nginx_status
EOF

echo "🔔 Setting up CPU alert..."
sudo tee /etc/netdata/health.d/cpu_custom.conf > /dev/null <<EOF
template: cpu_usage_80
      on: system.cpu
   class: Utilization
    type: System
component: CPU
  lookup: average -1m unaligned of user,system,softirq,irq,guest
   units: %
   every: 1m
    warn: \$this > 80
    crit: \$this > 90
  summary: CPU usage above 80%
     info: Average CPU utilization over the last minute exceeds 80%
       to: sysadmin
EOF

echo "🔄 Restarting Netdata..."
sudo systemctl restart netdata

echo "✅ Netdata setup complete!"
echo "Access dashboard via SSH tunnel:"
echo "ssh -L 19999:localhost:19999 your-server"
echo "Then open http://localhost:19999"
