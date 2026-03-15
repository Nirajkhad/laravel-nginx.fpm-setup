#!/bin/sh
set -e

# Export current user UID/GID
export APPLICATION_UID=$(id -u)
export APPLICATION_GID=$(id -g)

echo "Using APPLICATION_UID=$APPLICATION_UID and APPLICATION_GID=$APPLICATION_GID for docker-compose"

# Stop and remove all containers
docker stop $(docker ps -aq)

# Run docker-compose with arguments passed to this script
docker compose up --build