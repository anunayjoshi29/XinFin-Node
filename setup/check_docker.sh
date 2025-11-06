
#!/bin/bash

# Check if Docker is installed
if ! command -v docker >/dev/null 2>&1; then
    echo "ERROR: Docker is not installed."
    echo "Please run: sudo ./setup/install_docker.sh"
    exit 1
fi

# Check if Docker Compose v2 is available
if ! docker compose version >/dev/null 2>&1; then
    echo "ERROR: Docker Compose v2 is not installed."
    echo "Please run: sudo ./setup/install_docker.sh"
    exit 1
fi

# Validation successful
echo "Docker and Docker Compose v2 are installed and ready."
