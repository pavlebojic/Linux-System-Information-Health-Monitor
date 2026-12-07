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
