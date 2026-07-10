#!/bin/bash

# =============================================================
# Multi-Stack Platform - Server Setup Script
# Installs: Nginx, Node.js, Python/Flask, Java/Tomcat
# Author: Arslan
# Version: 1.0.0
# =============================================================

set -e  # Stop script if any command fails

echo "============================================="
echo "   Multi-Stack Platform - Server Setup"
echo "============================================="

# --- System Update ---
echo "[1/6] Updating system..."
sudo apt update -y && sudo apt upgrade -y

# --- Nginx Install ---
echo "[2/6] Installing Nginx..."
sudo apt install nginx -y
sudo systemctl enable nginx
sudo systemctl start nginx

# --- Node.js Install ---
echo "[3/6] Installing Node.js v20..."
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install nodejs -y
sudo npm install -g pm2

# --- Python/Flask Install ---
echo "[4/6] Installing Python & Flask..."
sudo apt install python3 python3-pip python3-venv -y
python3 -m venv ~/flaskenv
source ~/flaskenv/bin/activate
pip install -r services/python-service/requirements.txt
deactivate

# --- Java Install ---
echo "[5/6] Installing Java 17..."
sudo apt install openjdk-17-jdk -y

# --- Done ---
echo "[6/6] Setup Complete!"
echo "============================================="
echo "Nginx:    $(nginx -v 2>&1)"
echo "Node.js:  $(node -v)"
echo "Python:   $(python3 --version)"
echo "Java:     $(java -version 2>&1 | head -1)"
echo "============================================="
