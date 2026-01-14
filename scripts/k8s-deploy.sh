#!/bin/bash
set -e

NAMESPACE="muchtodo-namespace"

# Create namespace if it doesn't exist
kubectl get namespace $NAMESPACE &>/dev/null || kubectl create namespace $NAMESPACE

# Apply Kubernetes manifests
echo "Deploying resources to Kubernetes namespace: $NAMESPACE..."
kubectl apply -f k8s/ -n $NAMESPACE

echo "Deployment completed."
