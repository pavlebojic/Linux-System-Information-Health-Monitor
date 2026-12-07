#!/bin/bash

# Linux System Information & Health Monitor
# Project 01 - DevOps Learning Portfolio

echo "=================================="
echo "       LINUX SYSTEM MONITOR"
echo "=================================="

echo ""
echo "System information"
echo "__________________________________"
echo ""

echo "Hostname: $(hostname)"
echo "OS: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2)"
echo "Kernel: $(uname -r)"
echo "Current User: $(whoami)"
echo "Uptime: $(uptime -p)"

echo ""
echo "=================================="
echo "       SYSTEM CHECK COMPLETE"
echo "=================================="


echo ""
echo "=================================="
echo "          CPU MONITORING"
echo "=================================="
echo""

echo "CPU Model: $(lscpu | grep "Model name" | cut -d ':' -f 2 | xargs)"
echo "CPU Archhitecture: $(uname -m)"
echo "CPU Cores: $(lscpu| grep "Core(s) per socket:" | cut -d ":" -f 2| xargs)"
read LOAD_1 LOAD_5 LOAD_15 < <(awk '{print $1, $2, $3}' /proc/loadavg)
echo "CPU Load Average:"
echo "1 minute: $LOAD_1"
echo "5 minutes: $LOAD_5"
echo "15 minutes: $LOAD_15"

