#!/bin/bash

# ==============================================================================
# Linux Server Automated Setup Script
# Description: Provisions a fresh Ubuntu server with security hardening.
# Author: [Your Name]
# ==============================================================================

set -e # Exit on error
set -o pipefail # Fail if any part of a pipe fails

# --- Configuration ---
NEW_USER="deploy"
SSH_PORT=22
PKGS=(
    git
    curl
    vim
    wget
    ufw
    build-essential
    software-properties-common
)

# --- Colors ---
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# Check for root
if [[ $EUID -ne 0 ]]; then
   error "This script must be run as root"
fi

log "Starting Ubuntu Server Automation..."

# 1. Update System
log "Updating package lists and upgrading system packages..."
apt-get update -y
apt-get upgrade -y
success "System packages updated."

# 2. Install Essential Tools
log "Installing common utilities: ${PKGS[*]}"
apt-get install -y "${PKGS[@]}"
success "Utilities installed."

# 3. User Management
if id "$NEW_USER" &>/dev/null; then
    log "User $NEW_USER already exists. Skipping creation."
else
    log "Creating non-root administrative user: $NEW_USER"
    useradd -m -s /bin/bash "$NEW_USER"
    usermod -aG sudo "$NEW_USER"
    log "Setting up SSH directory for $NEW_USER..."
    mkdir -p "/home/$NEW_USER/.ssh"
    chmod 700 "/home/$NEW_USER/.ssh"
    # Note: Developer should manually add SSH keys here or via Cloud-init
    touch "/home/$NEW_USER/.ssh/authorized_keys"
    chmod 600 "/home/$NEW_USER/.ssh/authorized_keys"
    chown -R "$NEW_USER:$NEW_USER" "/home/$NEW_USER/.ssh"
    success "User $NEW_USER created and added to sudoers."
fi

# 4. Security Hardening (SSH)
log "Applied SSH hardening: Disabling Root Login & Password Authentication..."
sed -i 's/^#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sed -i 's/^PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config
sed -i 's/^#PubkeyAuthentication.*/PubkeyAuthentication yes/' /etc/ssh/sshd_config
systemctl restart ssh
success "SSH hardened."

# 5. Firewall Configuration (UFW)
log "Configuring UFW (Firewall)..."
ufw default deny incoming
ufw default allow outgoing
ufw allow ssh
ufw allow http
ufw allow https
echo "y" | ufw enable
success "Firewall enabled (SSH, HTTP, HTTPS allowed)."

log "------------------------------------------------------"
success "Automation COMPLETE!"
log "Next Steps:"
log "1. Copy your public SSH key to /home/$NEW_USER/.ssh/authorized_keys"
log "2. Log in as $NEW_USER: ssh $NEW_USER@your_server_ip"
log "------------------------------------------------------"
