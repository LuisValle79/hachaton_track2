#!/bin/bash

echo "Deploying to Kubernetes..."

# Apply namespace
kubectl apply -f k8s/namespace.yaml

# Apply secret
kubectl apply -f k8s/secret.yaml

# Apply deployment
kubectl apply -f k8s/deployment.yaml

# Apply service
kubectl apply -f k8s/service.yaml

echo "Deployment completed!"

# Check status
echo "Checking deployment status..."
kubectl get pods -n luisvalle-15-namespace
kubectl get services -n luisvalle-15-namespace