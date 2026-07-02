#!/bin/bash

# Test script - Puts load on the system to test the monitoring dashboard

echo "🔥 Starting load test..."
echo "Watch your Netdata dashboard at http://localhost:19999"
echo ""

# Test 1 — CPU stress
echo "📊 Test 1: CPU stress (30 seconds)..."
# Uses yes command to generate CPU load on all available cores
CORES=$(nproc)
echo "Stressing $CORES CPU cores..."
for i in $(seq 1 $CORES); do
    yes > /dev/null &
done
sleep 30

# Kill all yes processes
kill $(pgrep yes) 2>/dev/null
echo "✅ CPU stress done"
echo ""

# Test 2 — Memory stress
echo "📊 Test 2: Memory stress (15 seconds)..."
# Allocates ~256MB of memory
python3 -c "
data = ' ' * (256 * 1024 * 1024)
import time
time.sleep(15)
" &
sleep 15
echo "✅ Memory stress done"
echo ""

# Test 3 — Disk I/O stress
echo "📊 Test 3: Disk I/O stress (15 seconds)..."
dd if=/dev/zero of=/tmp/testfile bs=1M count=256 oflag=direct 2>/dev/null
rm /tmp/testfile
echo "✅ Disk I/O stress done"
echo ""

# Test 4 — Network stress (HTTP requests to Nginx)
echo "📊 Test 4: HTTP requests to Nginx (100 requests)..."
for i in $(seq 1 100); do
    curl -s http://localhost > /dev/null
done
echo "✅ HTTP stress done"
echo ""

echo "🎉 Load test complete! Check your Netdata dashboard for the results."
