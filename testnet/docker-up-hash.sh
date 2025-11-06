#!/bin/bash

# Source common Docker check
source "$(dirname "$0")/../setup/check_docker.sh"

docker compose -f docker-compose-hash-rpc.yml up -d --build --force-recreate
