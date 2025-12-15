@echo off
echo Deploying to Kubernetes...

echo Applying namespace...
kubectl apply -f k8s/namespace.yaml

echo Applying secret...
kubectl apply -f k8s/secret.yaml

echo Applying deployment...
kubectl apply -f k8s/deployment.yaml

echo Applying service...
kubectl apply -f k8s/service.yaml

echo Deployment completed!

echo Checking deployment status...
kubectl get pods -n luisvalle-15-namespace
kubectl get services -n luisvalle-15-namespace

pause