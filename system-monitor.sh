#!/bin/bash

# Linux System Information & Health Monitor
# Project 01 - DevOps Learning Portfolio

echo "=================================="
echo "       LINUX SYSTEM MONITOR"
echo "=================================="

necho ""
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

echo ""
echo "=================================="
echo "        Memory MONITORING"
echo "=================================="
echo""

echo "Total RAM: $(free -h | awk '/^Mem:/ {print $2}')"
echo "Used RAM: $(free -h | awk '/^Mem:/ {print $3}')"
echo "Available RAM: $(free -h | awk '/^Mem:/ {print $7}')"
echo "Free RAM: $(free -h | awk '/^Mem:/ {print $4}')"
TOTAL_RAM=$(free -b | awk '/^Mem:/ {print $2}')
USED_RAM=$(free -b | awk '/^Mem:/ {print $3}')
RAM_USAGE=$(awk -v USED="$USED_RAM" -v TOTAL="$TOTAL_RAM" 'BEGIN { printf "%.2f", (USED / TOTAL) * 100 }')
echo "RAM Usage: ${RAM_USAGE}%"
echo""
echo "Swap Total: $(free -h | awk '/^Swap:/ {print $2}')"
echo "Swap Used: $(free -h | awk '/^Swap:/ {print $3}')"
echo "Swap free: $(free -h | awk '/^Swap:/ {print $4}')"
TOTAL_SWAP=$(free -b | awk '/^Swap:/ {print $2}')
USED_SWAP=$(free -b | awk '/^Swap:/ {print $3}')
SWAP_USAGE=$(awk -v SWAPU="$USED_RAM" -v SWAPT="$TOTAL_RAM" 'BEGIN { printf "%.2f", (SWAPU / SWAPT) * 100 }')
echo "SWAP Usage: ${SWAP_USAGE}%"

echo ""
echo "=================================="
echo "         Disk MONITORING"
echo "=================================="
echo""

echo "Filesystem: $(df -h | awk 'NR == 2 {print $1}')"
echo "Mount Point: $(df -h | awk 'NR == 2 {print $6}')"
echo "Total Space: $(df -h | awk 'NR == 2 {print $2}')"
echo "Used Space: $(df -h | awk 'NR == 2 {print $3}')"
echo "Available Space: $(df -h | awk 'NR == 2 {print $4}')"
echo "Disk Usage: $(df -h | awk 'NR == 2 {print $5}')"



