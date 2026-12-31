<div align="center">

# 🐮 Wisecow — Cloud Native Kubernetes Deployment

### Containerization · Kubernetes · HTTPS/TLS · Automated CI/CD · Linux Monitoring

<p>
  <img src="https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker&logoColor=white" />
  <img src="https://img.shields.io/badge/Kubernetes-Orchestration-326CE5?logo=kubernetes&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub_Actions-CI%2FCD-2088FF?logo=githubactions&logoColor=white" />
  <img src="https://img.shields.io/badge/HTTPS-TLS-2E8B57?logo=letsencrypt&logoColor=white" />
  <img src="https://img.shields.io/badge/Shell-Bash-4EAA25?logo=gnubash&logoColor=white" />
</p>

**A hands-on DevOps project that packages the Wisecow application into a Docker image, deploys it on Kubernetes, exposes it through an Ingress with TLS, and automates image delivery using GitHub Actions.**

</div>

---

## 📌 Project Overview

This project demonstrates an end-to-end DevOps workflow for the **Wisecow** application.

The application is containerized using Docker and deployed to a Kubernetes cluster running on an AWS EC2 Ubuntu instance with Minikube. A Kubernetes Service provides internal application access, while an NGINX Ingress routes HTTP/HTTPS traffic to the application. TLS is configured through a Kubernetes TLS Secret.

A GitHub Actions workflow builds and pushes a Docker image to Docker Hub. A self-hosted GitHub Actions runner on the EC2 host performs the Kubernetes deployment update.

The project also includes two Bash utilities:
- **System Health Monitor** — reports CPU, memory, disk usage and top processes, with memory/disk threshold alerts.
- **Log Analyzer** — reports HTTP 404 errors, frequently requested paths and top client IP addresses from an access log.

## 🏗️ Architecture

```mermaid
flowchart TD
    A["Developer pushes code"] --> B["GitHub Repository"]
    B --> C["GitHub Actions CI"]
    C --> D["Build Docker Image"]
    D --> E["Push Image to Docker Hub"]
    E --> F["Self-hosted GitHub Actions Runner"]
    F --> G["kubectl updates Kubernetes Deployment"]
    G --> H["Kubernetes Pods"]
    I["Browser / Client"] --> J["NGINX Ingress"]
    J --> K["TLS Secret"]
    J --> L["Kubernetes Service"]
    L --> H
```

### Request flow

1. A client sends a request to the Ingress endpoint.
2. NGINX Ingress handles incoming traffic and uses the configured TLS Secret for HTTPS.
3. The Ingress forwards the request to the Kubernetes Service.
4. The Service routes traffic to the Wisecow application Pod.
5. The container runs the Wisecow shell application on port **4499**.

### CI/CD flow

1. A code push to the `main` branch triggers GitHub Actions.
2. The workflow builds the Docker image.
3. GitHub Actions authenticates to Docker Hub using repository secrets.
4. The image is pushed with the Git commit SHA as its tag.
5. The self-hosted runner updates the Kubernetes Deployment to use the new image.
6. `kubectl rollout status` checks the rollout result.

## 🧰 Technology Stack

| Area | Tools |
|---|---|
| Cloud / Infrastructure | AWS EC2, Ubuntu |
| Containerization | Docker |
| Container Registry | Docker Hub |
| Orchestration | Kubernetes, Minikube |
| Traffic Routing | Kubernetes Service, NGINX Ingress |
| Transport Security | TLS certificate, Kubernetes Secret |
| CI/CD | GitHub Actions, Self-hosted Runner |
| Scripting | Bash, Linux utilities |
| Source Control | Git, GitHub |

## 📂 Project Structure

```text
Project_wisecow/
│
├── .github/
│   └── workflows/
│       └── ci-cd.yaml          # GitHub Actions build and deployment workflow
│
├── k8s/
│   ├── deployment.yaml         # Wisecow Kubernetes Deployment
│   ├── service.yaml            # Service exposing application port 4499
│   └── ingress.yaml            # NGINX Ingress and HTTPS routing
│
├── scripts/
│   ├── system-health.sh        # CPU, memory, disk and process monitoring
│   └── log-analyzer.sh         # Access log analysis
│
├── screenshots/                # Project execution screenshots
│
├── Dockerfile                   # Docker image definition
├── wisecow.sh                   # Wisecow application startup script
├── .gitignore                   # Excludes local and sensitive files
└── README.md                    # Project documentation
```

> **Security note:** `k8s/tls.key` and `k8s/tls.crt` are local certificate files and should not be committed to the public repository. The TLS Secret is created in the Kubernetes cluster.

## 🚀 Deployment Guide

### 1. Prerequisites

- An Ubuntu Linux host (the project was deployed on AWS EC2).
- Docker installed and running.
- `kubectl` installed.
- Minikube installed and started with the Docker driver.
- Git and OpenSSL installed.

### 2. Clone the repository

```bash
git clone https://github.com/sachin-rathod-tech/Project_wisecow.git
cd Project_wisecow
```

### 3. Build and run the Docker image

```bash
docker build -t rathodsr/wisecow:v1 .
docker run -d --name wisecow -p 4499:4499 rathodsr/wisecow:v1
```

Open `http://<EC2-PUBLIC-IP>:4499` when the required network access is configured.

### 4. Start Minikube

```bash
minikube start --driver=docker
kubectl get nodes
```

### 5. Deploy the application

```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

kubectl get deployments
kubectl get pods
kubectl get services
```

The application listens on container port **4499**. The Service selects the application Pods using the matching label configured in the Deployment.

### 6. Configure NGINX Ingress and TLS

Enable the Minikube Ingress add-on:

```bash
minikube addons enable ingress
```

Create a self-signed certificate for the local test hostname:

```bash
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout tls.key -out tls.crt \
  -subj "/CN=wisecow.local"
```

Create the Kubernetes TLS Secret:

```bash
kubectl create secret tls wisecow-tls \
  --cert=tls.crt --key=tls.key
```

Apply the Ingress:

```bash
kubectl apply -f k8s/ingress.yaml
kubectl get ingress
kubectl get pods -n ingress-nginx
```

Test HTTPS from the EC2 host using the Minikube IP:

```bash
curl -k --resolve wisecow.local:443:$(minikube ip) https://wisecow.local
```

`-k` is used only because this demonstration uses a self-signed certificate. For a production deployment, use a trusted certificate and a properly configured DNS hostname.

## ⚙️ GitHub Actions CI/CD

Workflow file: `.github/workflows/ci-cd.yaml`

The workflow:
- Runs when code is pushed to the `main` branch.
- Checks out the repository.
- Logs in to Docker Hub using GitHub Actions secrets.
- Builds and pushes the image tagged with `${{ github.sha }}`.
- Uses a self-hosted runner to update the Kubernetes Deployment.
- Waits for the rollout to complete.

### Required GitHub repository secrets

| Secret | Description |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub username |
| `DOCKERHUB_TOKEN` | Docker Hub personal access token with required push permission |

Configure these under **Repository → Settings → Secrets and variables → Actions**.

### Self-hosted runner

The deployment job uses `runs-on: self-hosted`. The runner must be registered to this repository and run on a host that has access to the target Kubernetes cluster and a working `kubectl` configuration.

## 🖥️ Problem 2 — Linux Bash Utilities

### 1. System Health Monitor

File: `scripts/system-health.sh`

Run:

```bash
chmod +x scripts/system-health.sh
./scripts/system-health.sh
```

The script displays:
- CPU usage summary.
- Memory usage.
- Root filesystem disk usage.
- Top five processes by CPU usage.
- Warning messages when memory or disk usage exceeds **80%**.

### 2. Log Analyzer

File: `scripts/log-analyzer.sh`

Run it with an NGINX/Apache-style access log:

```bash
chmod +x scripts/log-analyzer.sh
./scripts/log-analyzer.sh /path/to/access.log
```

The script reports:
- Total HTTP 404 responses.
- Top five requested paths.
- Top five client IP addresses.

A sample log can be used to test the script if a web server access log is not available.

## 📸 Project Screenshots

| Screenshot | View |
|---|---|
| Kubernetes Pod Status | [View Screenshot](Screenshorts.md#kubernets-pod-status) |
| Docker Hub Image Push | [View Screenshot](Screenshorts.md#docker-hub-push-images) |
| Image Pull Error Fix | [View Screenshot](Screenshorts.md#slove-images-pull-error) |
| Wisecow Application Running | [View Screenshot](Screenshorts.md#wisecow-application-running) |
| HTTPS / TLS Test | [View Screenshot](Screenshorts.md#https-tls-test-result) |
| GitHub Actions Runner | [View Screenshot](Screenshorts.md#runner) |
| Build Stage Failure | [View Screenshot](Screenshorts.md#build-stage-fail) |
| Pipeline Troubleshooting | [View Screenshot](Screenshorts.md#slove-this-problem) |
| Docker Hub Login Issue | [View Screenshot](Screenshorts.md#problem-is-docker-hub-login) |
When the corresponding files are added, display them in this section, for example:

<img width="945" height="479" alt="Screenshot 2026-12-30 232521" src="https://github.com/user-attachments/assets/affd9397-ab98-43f7-b1db-c638ff442182" />


## 🔐 Security Notes

- Do not commit Docker Hub tokens, GitHub runner registration tokens, private keys or other credentials.
- Keep `tls.key` out of source control.
- Use GitHub Actions repository secrets for registry credentials.
- The self-signed TLS certificate is suitable for a lab demonstration, not public production trust.
- Restrict EC2 Security Group inbound rules to only the ports and source addresses required for testing.

## 👨‍💻 Author

**Sachin Rathod**

- GitHub: [sachin-rathod-tech](https://github.com/sachin-rathod-tech)
- Project Repository: [Project_wisecow](https://github.com/sachin-rathod-tech/Project_wisecow)
- Docker Hub: [rathodsr/wisecow](https://hub.docker.com/r/rathodsr/wisecow)
<a href="https://www.linkedin.com/in/sachin-rathod-4a3737239?utm_source=share_via&utm_content=profile&utm_medium=member_android">
<img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white"/>
</a>


---

<div align="center">

**Built as a hands-on DevOps project — from Docker image creation to Kubernetes deployment and automated delivery.**

</div>
