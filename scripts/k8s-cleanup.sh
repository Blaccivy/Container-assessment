#!/bin/bash
set -e

NAMESPACE="muchtodo-namespace"

echo "Deleting Kubernetes resources in namespace: $NAMESPACE..."
kubectl delete -f k8s/ -n $NAMESPACE || true

echo "Cleanup completed."
