#!/bin/bash
set -e  # Exit immediately if any command fails

IMAGE_NAME="vaibhavgumalwad/myapp"
IMAGE_TAG="latest"

echo "Building Docker image locally..."
docker build -t $IMAGE_NAME:$IMAGE_TAG .

# Uncomment below only if you have Docker Hub login setup in Jenkins
# echo "Pushing Docker image to Docker Hub..."
# docker push $IMAGE_NAME:$IMAGE_TAG

echo "Docker build completed successfully!"
exit 0

