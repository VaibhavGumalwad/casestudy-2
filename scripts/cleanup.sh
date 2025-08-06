#!/bin/bash
set -e
echo "Stopping and removing Docker container..."
docker rm -f myapp || true
echo "Removing Docker image..."
docker rmi myapp:latest || true
