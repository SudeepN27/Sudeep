#!/bin/bash

echo "===== SERVER HEALTH CHECK ====="

# Disk Usage
disk=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$disk" -gt 80 ]; then
  echo "⚠️ Disk usage high: $disk%"
else
  echo "✅ Disk usage: $disk%"
fi

# Memory Usage
mem=$(free | awk '/Mem:/ {printf("%.0f"), $3/$2 * 100}')

if [ "$mem" -gt 80 ]; then
  echo "⚠️ Memory usage high: $me%"
else
  echo "✅ Memory usage: $mem%"
fi

# CPU Load
cpu=$(top -bn1 | grep "load average" | awk '{print $10}' | sed 's/,//')

echo "💻 CPU Load: $cpu"

echo "===== CHECK COMPLETE ====="
