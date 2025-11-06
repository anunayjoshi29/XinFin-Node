#!/bin/bash

set -e  # Exit on error

# Check if already installed
if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
    echo "Docker and Docker Compose v2 are already installed."
    docker --version
    docker compose version | head -n1
    exit 0
fi

# Check sudo
if [ "$EUID" -ne 0 ] && ! sudo -n true 2>/dev/null; then
    echo "ERROR: This script requires sudo privileges."
    exit 1
fi

# Source system compatibility check
source "$(dirname "$0")/check_system.sh"

echo "Installing Docker and Docker Compose v2..."

# Install prerequisites
sudo apt-get update
sudo apt-get install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    software-properties-common

# Add Docker repository
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository \
    "deb [arch=amd64] https://download.docker.com/linux/ubuntu \
    $(lsb_release -cs) \
    stable"

# Install Docker and Docker Compose plugin
sudo apt-get update
sudo apt-get install -y docker-ce docker-compose-plugin

# Start Docker service
sudo systemctl start docker 2>/dev/null || true
sudo systemctl enable docker 2>/dev/null || true

# Verify installation
echo ""
echo "Installation complete!"
docker --version
docker compose version | head -n1
echo ""
echo "Note: You may need to add your user to the docker group:"
echo "  sudo usermod -aG docker \$USER"

