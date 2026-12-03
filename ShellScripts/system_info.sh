#!/bin/bash

# System Information Script

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

echo "Current User: $(whoami)"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo "Kernel Version:"
uname -r

echo "CPU Information:"
lscpu | grep "Model name" | head -1

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h /

echo "================================"
echo "System Information Completed"
echo "================================"
