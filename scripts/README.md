Container Assessment Project
Comprehensive guide to building, running, and deploying the application using Docker and Kubernetes.

# Prerequisites
Docker
Docker Compose
kubectl
A Kubernetes cluster (Kind, Minikube, or remote cluster)
Optional: openssl (for MongoDB keyfile generation)

# Automation Scripts

   docker-build.sh	                Builds Docker images for the application

   docker-run.sh	                Runs the application using Docker Compose

   k8s-deploy.sh	                Deploys Kubernetes manifests (MongoDB & backend)
   
   k8s-cleanup.sh	                Deletes Kubernetes resources created by the project

# Make scripts executable:
   chmod +x scripts/*.sh

 # Docker Setup

# Build Docker Image
   ./scripts/docker-build.sh

# Run Services with Docker Compose

   ./scripts/docker-run.sh

# Verify Running Containers
   docker ps

 # Kubernetes Deployment

# Create Namespace

   kubectl apply -f kubernetes/namespace.yaml

 # Deploy Application
   ./scripts/k8s-deploy.sh

# This will deploy:
# MongoDB (stateful deployment with PVC, Secret, ConfigMap, Service)
# Backend Application (Deployment, Secret, ConfigMap, Service)
# Ingress (for exposing backend endpoints)

# Verify Deployment
   kubectl get all -n <namespace>

   # Accessing Services
# Backend: via kubectl port-forward or Ingress depending on setup
# MongoDB: internally in the cluster (or exposed if needed via Service type NodePort)

  # Example port-forward:
   kubectl port-forward svc/backend 8080:80 -n <namespace>


# Cleanup

  # Docker
  docker-compose down
  docker system prune -f

  # Kubernetes
  ./scripts/k8s-cleanup.sh

# Notes
 # Keep your Docker images and Kubernetes manifests up to date.
 # MongoDB keyfile and secrets are managed in kubernetes/mongodb/mongodb-secret.yaml.
 # Namespace management is handled in kubernetes/namespace.yaml and k8s-deploy.sh.
 # Modify scripts if adding more services or environments.