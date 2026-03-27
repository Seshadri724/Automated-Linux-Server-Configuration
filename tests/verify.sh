#!/bin/bash

# ==============================================================================
# Server Setup Verification Script
# Description: Checks if the server was correctly provisioned and hardened.
# ==============================================================================

set -e

# --- Configuration ---
CHECK_USER="deploy"

# --- Colors ---
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

check() {
    if $1; then
        echo -e "${GREEN}[PASS]${NC} $2"
    else
        echo -e "${RED}[FAIL]${NC} $2"
    fi
}

echo -e "${BLUE}Starting Server Verification...${NC}"

# 1. Check User
check "id $CHECK_USER &>/dev/null" "User '$CHECK_USER' exists"
check "groups $CHECK_USER | grep -q sudo" "User '$CHECK_USER' has sudo privileges"

# 2. Check SSH Configuration
check "grep -q '^PermitRootLogin no' /etc/ssh/sshd_config" "SSH: Root login disabled"
check "grep -q '^PasswordAuthentication no' /etc/ssh/sshd_config" "SSH: Password authentication disabled"

# 3. Check Firewall
check "ufw status | grep -q 'Status: active'" "Firewall (UFW) is active"
check "ufw status | grep -q '22/tcp.*ALLOW'" "Firewall: Port 22 (SSH) allowed"
check "ufw status | grep -q '80/tcp.*ALLOW'" "Firewall: Port 80 (HTTP) allowed"
check "ufw status | grep -q '443/tcp.*ALLOW'" "Firewall: Port 443 (HTTPS) allowed"

# 4. Check Packages
check "command -v git &>/dev/null" "Git is installed"
check "command -v curl &>/dev/null" "Curl is installed"
check "command -v vim &>/dev/null" "Vim is installed"

echo -e "${BLUE}Verification Complete!${NC}"
