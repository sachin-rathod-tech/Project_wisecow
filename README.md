# Wisecow Kubernetes Deployment

## Project Overview
Containerized Wisecow application deployed on Kubernetes with HTTPS/TLS support and GitHub Actions CI/CD.

## Technologies
- Docker
- Kubernetes
- Minikube
- NGINX Ingress
- TLS / HTTPS
- GitHub Actions
- Docker Hub
- Bash

## Project Structure
- Dockerfile: Builds the Wisecow Docker image.
- wisecow.sh: Application startup script.
- k8s/deployment.yaml: Kubernetes Deployment.
- k8s/service.yaml: Kubernetes Service.
- k8s/ingress.yaml: HTTPS Ingress configuration.
- scripts/system-health.sh: System health monitoring.
- scripts/log-analyzer.sh: Web log analysis.
- .github/workflows/ci-cd.yaml: CI/CD pipeline.

## Kubernetes Deployment
Apply the Kubernetes manifests:

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/ingress.yaml
