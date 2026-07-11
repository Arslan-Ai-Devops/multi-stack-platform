#!/bin/bash

# =============================================================
# System Information Script
# Multi-Stack Platform — DevOps Internship
# =============================================================

echo "============================================="
echo "   SYSTEM INFORMATION"
echo "============================================="
echo "Hostname:  $(hostname)"
echo "OS:        $(lsb_release -d | cut -f2)"
echo "Kernel:    $(uname -r)"
echo "CPU Cores: $(nproc)"
echo "RAM:       $(free -h | awk '/^Mem:/{print $2}')"
echo "Disk Free: $(df -h / | awk 'NR==2{print $4}')"
echo "Uptime:    $(uptime -p)"
echo "IP:        $(hostname -I | awk '{print $1}')"
echo "============================================="