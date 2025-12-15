#!/bin/bash

# Build the Maven project
echo "Building Maven project..."
./mvnw clean package -DskipTests

# Build Docker image
echo "Building Docker image..."
docker build -t luisvalle1ht-15-luis-valle:latest .

# Tag for Docker Hub
docker tag luisvalle1ht-15-luis-valle:latest luisvalle1ht-15-luis-valle:v1.0

# Push to Docker Hub
echo "Pushing to Docker Hub..."
docker push luisvalle1ht-15-luis-valle:latest
docker push luisvalle1ht-15-luis-valle:v1.0

echo "Build and push completed!"