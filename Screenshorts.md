# 📸 Wisecow DevOps Project — Implementation Screenshots

This document showcases the practical implementation, deployment, testing, and troubleshooting activities performed during the Wisecow DevOps project.

Each screenshot represents an important stage of the project, from Kubernetes deployment to automated CI/CD pipeline configuration.

---

## 1. Kubernetes Pod Status

This screenshot shows the Wisecow application deployed successfully on Kubernetes.

- Kubernetes Deployment is running with the desired replicas.
- Both application Pods are in the Running state.
- Pod status confirms that the application containers are successfully created.

<img width="959" src="https://github.com/user-attachments/assets/32397a4e-c390-4013-a252-bd0440759417" />

---

## 2. Docker Hub — Image Push

This screenshot demonstrates publishing the containerized Wisecow application to Docker Hub.

- Built the Docker image using the project Dockerfile.
- Tagged the image for the Docker Hub repository.
- Successfully pushed the image to the container registry.

<img width="891" src="https://github.com/user-attachments/assets/42132415-fae6-461b-8a0b-c75e7b16bb16" />

---

## 3. Troubleshooting — Image Pull Error

This screenshot captures the troubleshooting process for a Kubernetes image-pull issue.

- Identified the image-pull problem during Pod startup.
- Checked the container image name and availability.
- Worked on resolving the issue so Kubernetes could pull the image successfully.

<img width="941" src="https://github.com/user-attachments/assets/e00b6f7c-c7b0-44ea-88f4-80b331717601" />

---

## 4. Wisecow Application Running

This screenshot shows the Wisecow application running successfully after deployment.

- Verified application accessibility through the configured endpoint.
- Confirmed that the containerized application is responding.
- Validated the application after Kubernetes deployment.

<img width="945" src="https://github.com/user-attachments/assets/3d9803b8-106c-43dc-9214-842827a37c09" />

---

## 5. HTTPS / TLS Configuration Test

This screenshot demonstrates HTTPS testing for the Wisecow application using TLS.

- Configured a Kubernetes TLS Secret.
- Integrated TLS configuration with the NGINX Ingress.
- Tested secure HTTPS access to the application.

<img width="942" src="https://github.com/user-attachments/assets/ba659ea1-2047-4174-93ea-2f4b54b7803b" />

---

## 6. GitHub Actions — Self-hosted Runner

This screenshot shows the self-hosted GitHub Actions runner configured for Kubernetes deployment.

- Registered a self-hosted runner on the AWS EC2 instance.
- Connected the runner to the GitHub repository.
- Prepared the runner to execute deployment commands using kubectl.

<img width="959" src="https://github.com/user-attachments/assets/6e2b8d5c-8873-4c71-b3b0-da3c4de0e90f" />

---

## 7. CI/CD — Build Stage Failure

This screenshot captures an issue encountered during the GitHub Actions pipeline execution.

- Identified a failure during the Docker build or image-publishing workflow.
- Reviewed the workflow execution and error details.
- Investigated the cause before applying the fix.

<img width="737" src="https://github.com/user-attachments/assets/1d8b3fc6-4345-4598-ba34-f0f1ef5db98b" />

---

## 8. CI/CD Pipeline — Troubleshooting

This screenshot shows the troubleshooting work performed to resolve the pipeline issue.

- Investigated the GitHub Actions workflow failure.
- Checked the Docker Hub authentication configuration.
- Updated the required credentials and re-tested the workflow.

<img width="693" height="124" alt="Screenshot 2026-12-31 224956" src="https://github.com/user-attachments/assets/f83a9a1f-d00d-4023-a6b4-df63b0f05a95" />

---

## 9. Docker Hub Authentication Issue

This screenshot highlights the Docker Hub login issue encountered during CI/CD execution.

- Identified an authentication error while logging in to Docker Hub.
- Updated the Docker Hub access token in GitHub repository secrets.
- Re-ran the workflow and verified successful pipeline execution.

<img width="956" src="https://github.com/user-attachments/assets/71fedaf3-80b7-4726-a9d7-f619fdf289c3" />

---

<div align="center">

**Project: Wisecow — Docker | Kubernetes | AWS | GitHub Actions | CI/CD | TLS**

*Hands-on implementation, testing, and troubleshooting.*

</div>
