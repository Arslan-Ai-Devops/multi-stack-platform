#!/bin/bash

# =============================================================
# Multi-Stack Platform - Health Check Script
# Checks: Nginx, Node.js, Python/Flask, Java/Tomcat
# Author: Arslan
# Version: 1.0.0
# =============================================================

echo "============================================="
echo "   Multi-Stack Platform - Health Check"
echo "============================================="

# --- Nginx ---
if systemctl is-active --quiet nginx; then
    echo "✅ Nginx        - Running"
else
    echo "❌ Nginx        - Stopped"
fi

# --- Node.js (PM2) ---
if pm2 list | grep -q "online"; then
    echo "✅ Node.js/PM2  - Running"
else
    echo "❌ Node.js/PM2  - Stopped"
fi

# --- Python Flask ---
if systemctl is-active --quiet flaskapp; then
    echo "✅ Flask/Gunicorn - Running"
else
    echo "❌ Flask/Gunicorn - Stopped"
fi

# --- Java/Tomcat ---
if systemctl is-active --quiet tomcat; then
    echo "✅ Tomcat       - Running"
else
    echo "❌ Tomcat       - Stopped"
fi

# --- Ports Check ---
echo "---------------------------------------------"
echo "   Open Ports:"
echo "---------------------------------------------"
ss -tlnp | grep -E '80|3000|5000|8080|8081' | awk '{print "   " $4}'

echo "============================================="
