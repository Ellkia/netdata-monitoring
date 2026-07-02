#!/bin/bash

# Cleanup script - Removes Netdata and all its configuration files

set -e

echo "🧹 Starting cleanup..."

# Stop Netdata service
echo "⏹️ Stopping Netdata..."
sudo systemctl stop netdata
sudo systemctl disable netdata

# Remove Netdata
echo "🗑️ Removing Netdata..."
if [ -f /usr/libexec/netdata/netdata-uninstaller.sh ]; then
    sudo /usr/libexec/netdata/netdata-uninstaller.sh --yes --force
else
    sudo apt remove --purge netdata -y
fi

# Remove custom config files
echo "🗑️ Removing custom configuration files..."
sudo rm -f /etc/netdata/go.d/nginx.conf
sudo rm -f /etc/netdata/health.d/cpu_custom.conf

# Remove leftover directories
sudo rm -rf /etc/netdata
sudo rm -rf /var/lib/netdata
sudo rm -rf /var/cache/netdata
sudo rm -rf /var/log/netdata

echo "✅ Cleanup complete! Netdata has been removed."
