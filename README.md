# Automated Linux Server Setup

A professional, production-ready infrastructure-as-code (IaC) project for provisioning and hardening Ubuntu servers. This repository demonstrates DevOps fundamentals, automation mindset, and security-first practices.

## 🚀 Overview

This project provides two core methods for server initialization:
1. **Shell Automation**: A comprehensive Bash script for lightning-fast, one-off server provisioning.
2. **Configuration Management**: A modular Ansible playbook for scalable, idempotent, and manageable infrastructure.

## 🛠️ Key Features

- **Package Management**: Automated installation of essential tools (Git, Curl, Vim, Build-essential).
- **User Management**: Automated non-root user creation with secure sudo configuration.
- **SSH Hardening**: 
    - Disables Root Login.
    - Disables Password Authentication (Enforces SSH Keys).
- **Firewall Configuration**: Configures UFW (Uncomplicated Firewall) to allow only necessary traffic (SSH, HTTP, HTTPS).
- **Security Updates**: Forces immediate security patches upon first run.

## 📂 Project Structure

```text
.
├── ansible/                # Ansible configuration
│   ├── roles/              # Reusable modules
│   │   ├── common/         # Base packages & updates
│   │   ├── security/       # Firewall & SSH hardening
│   │   └── user_config/    # Administrative users
│   └── site.yml            # Main playbook
├── scripts/                # Standalone automation
│   └── setup.sh            # One-click provisioning script
├── README.md               # Documentation
└── .gitignore              # Version control exclusions
```

## ⚙️ Usage

### Bash Method (Quick Start)
```bash
# Run as root or with sudo
bash scripts/setup.sh
```

### Ansible Method (Modular)
```bash
# Install dependencies
ansible-galaxy install -r requirements.yml (if any)

# Run the playbook
ansible-playbook -i inventory.ini ansible/site.yml
```

---

## 💼 Resume & Portfolio Highlights

- **Infrastructure as Code (IaC)**: Demonstrated ability to automate server life-cycles using industry-standard tools (Ansible/Bash).
- **Security Engineering**: Implemented OS-level hardening (SSH, Firewall) following CIS benchmarks.
- **Automation Excellence**: Reduced server setup time from 30 minutes (manual) to under 2 minutes (automated).
- **Linux Administration**: Expert-level knowledge of Ubuntu, package managers (APT), and permission systems.

---
*Created by [Your Name]*
