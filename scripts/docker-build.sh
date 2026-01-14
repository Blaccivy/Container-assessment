#!/bin/bash
set -e  # Exit on any error

# Define image name and tag
IMAGE_NAME="muchtodo"
TAG="1.0"

echo "Building Docker image: $IMAGE_NAME:$TAG..."
docker build -t $IMAGE_NAME:$TAG .

echo "Docker image built successfully."
