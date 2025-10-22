#!/bin/bash

# Script to build and push Docker image to Docker Hub

DOCKER_IMAGE_NAME="assignment5-react-app"
DOCKER_TAG="latest"
DOCKER_HUB_USERNAME="your-dockerhub-username"  # Replace with your Docker Hub username

echo "Building Docker image..."

# Build the Docker image
docker build -t $DOCKER_HUB_USERNAME/$DOCKER_IMAGE_NAME:$DOCKER_TAG .

if [ $? -eq 0 ]; then
    echo "Docker image built successfully!"
    
    echo "Logging into Docker Hub..."
    docker login
    
    echo "Pushing image to Docker Hub..."
    docker push $DOCKER_HUB_USERNAME/$DOCKER_IMAGE_NAME:$DOCKER_TAG
    
    if [ $? -eq 0 ]; then
        echo "Image pushed successfully to Docker Hub!"
        echo "Image: $DOCKER_HUB_USERNAME/$DOCKER_IMAGE_NAME:$DOCKER_TAG"
    else
        echo "Failed to push image to Docker Hub"
        exit 1
    fi
else
    echo "Failed to build Docker image"
    exit 1
fi
