#!/bin/bash

# Network monitoring collection script for Huawei switches

echo "Starting network monitoring..."

# Test connectivity to switches
echo "Testing switch connectivity..."
for i in 1 2 3; do
    if timeout 2 bash -c "</dev/tcp/huawei-switch-$i/22" 2>/dev/null; then
        echo "✓ HuaweiSwitch$i reachable"
    else
        echo "✗ HuaweiSwitch$i unreachable"
    fi
done

# Check Prometheus
echo "Checking Prometheus..."
curl -s http://prometheus:9090/api/v1/targets | jq -r '.data.activeTargets[] | .labels.instance' 2>/dev/null || echo "Prometheus not responding"

echo "Monitoring started"
tail -f /dev/null
