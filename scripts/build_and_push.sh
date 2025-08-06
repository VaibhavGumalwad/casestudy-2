#!/bin/bash
set -e

echo "Building Docker image locally..."


cd "$(dirname "$0")/.."


docker build -t myapp:latest ./src

echo "Docker image built successfully: myapp:latest"

