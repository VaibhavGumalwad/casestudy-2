#!/bin/bash
set -e
echo "Building Docker image locally..."
docker build -t myapp:latest ../src

