#!/bin/bash

# Source common Docker check
source "$(dirname "$0")/../setup/check_docker.sh"

docker compose -f docker-compose.yml up -d --build --force-recreate
