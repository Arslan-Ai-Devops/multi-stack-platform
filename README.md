# 🚀 Multi-Stack Platform

![Status](https://img.shields.io/badge/Status-Live-brightgreen)
![AWS](https://img.shields.io/badge/Cloud-AWS%20EC2-orange)
![Nginx](https://img.shields.io/badge/Proxy-Nginx-green)
![License](https://img.shields.io/badge/License-MIT-blue)

> Production-grade multi-stack web platform deployed on AWS EC2 — serving multiple applications through a single Nginx reverse proxy with SSL and custom domain.

---

## 🏗️ Architecture
Internet
│
▼
[arslanaips.online] ← SSL (Let's Encrypt)
│
▼
[Nginx Reverse Proxy :80/:443]
│
├──/node/    → Node.js    :3000 (PM2)
├──/python/  → Flask      :5000 (Gunicorn + Systemd)
├──/java/    → Tomcat     :8080
└──/apache/  → Apache     :8081

## 🛠️ Tech Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Ubuntu | 24.04 LTS | Operating System |
| Nginx | 1.24 | Reverse Proxy + Web Server |
| Node.js | v20 | JavaScript Runtime |
| PM2 | Latest | Node.js Process Manager |
| Python | 3.11 | Python Runtime |
| Flask | 3.0.3 | Python Web Framework |
| Gunicorn | 22.0.0 | Python WSGI Server |
| Java | 17 (OpenJDK) | Java Runtime |
| Apache Tomcat | 10.1.57 | Java Application Server |
| Apache HTTP | 2.4 | Web Server |
| Let's Encrypt | - | SSL Certificate |

---

## 🌐 Live URLs

| Service | URL |
|---------|-----|
| Node.js | https://arslanaips.online/node/ |
| Python Flask | https://arslanaips.online/python/ |
| Java/Tomcat | https://arslanaips.online/java/ |
| Apache | https://arslanaips.online/apache/ |

---

## 📁 Project Structure
multi-stack-platform/
├── infrastructure/
│   ├── nginx/
│   │   ├── nginx.conf
│   │   └── sites/
│   └── systemd/
│       └── flaskapp.service
├── services/
│   ├── nodejs-service/
│   │   ├── app.js
│   │   └── package.json
│   ├── python-service/
│   │   ├── app.py
│   │   └── requirements.txt
│   └── java-service/
│       └── myapp/
│           └── index.html
├── scripts/
│   ├── setup-server.sh
│   └── health-check.sh
└── docs/

---

## ⚡ Quick Setup

```bash
# Clone repo
git clone git@github.com:arslan7072/multi-stack-platform.git
cd multi-stack-platform

# Run setup script on fresh Ubuntu EC2
chmod +x scripts/setup-server.sh
./scripts/setup-server.sh

# Check all services
chmod +x scripts/health-check.sh
./scripts/health-check.sh
```

---

## 👨‍💻 Author

**Arslan** — DevOps Engineer
- GitHub: [@arslan7072](https://github.com/arslan7072)

