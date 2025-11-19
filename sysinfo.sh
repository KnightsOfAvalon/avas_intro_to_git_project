#!/bin/bash

echo "--- System Information ---"
echo "Hostname: $(hostname)"
echo "Kernel Version: $(uname -r)"
echo "Operating System: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'=' -f2 | tr -d '"')"
echo "CPU: $(lscpu | grep 'Model name' | cut -d':' -f2 | sed -e 's/^[[:space:]]*//')"
echo "Memory: $(free -h | grep Mem | awk '{print $2}')"
echo "Disk Usage (Root): $(df -h / | grep / | awk '{print $5}')"
echo "--- End of System Information ---"
