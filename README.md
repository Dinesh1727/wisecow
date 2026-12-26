# Wisecow Application: Docker, Kubernetes & CI/CD Deployment

## 1. Project Overview

This project demonstrates the containerisation and deployment of the Wisecow application using Docker and Kubernetes, with automated CI/CD using GitHub Actions and TLS encryption through Kubernetes Ingress.

## 2. Technologies Used

- Docker
- Kubernetes
- Kind
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress Controller
- TLS / SSL
- Ubuntu
- Git and GitHub

## 3. Implementation

### Docker Containerisation
- Created a Dockerfile using Ubuntu 22.04.
- Installed required dependencies: Fortune, Cowsay and Netcat.
- Containerised the Wisecow application.
- Exposed application port 4499.

### Kubernetes Deployment
- Created a Kind Kubernetes cluster.
- Deployed Wisecow using Kubernetes Deployment.
- Configured two application replicas.
- Exposed the application using a Kubernetes NodePort Service.

### Continuous Integration
- Configured GitHub Actions.
- Automatically builds the Docker image on pushes to the main branch.
- Pushes Docker images to GitHub Container Registry.
- Publishes both latest and commit-specific image tags.

### Continuous Deployment
- Configured a GitHub self-hosted runner on Windows.
- Automated Docker image pulling and loading into the Kind cluster.
- Updated the Kubernetes Deployment automatically.
- Verified successful rollout.

### TLS Configuration
- Installed the NGINX Ingress Controller.
- Configured Ingress with hostname `wisecow.local`.
- Created a self-signed TLS certificate.
- Configured HTTPS access through port 8443.

## 4. Verification Results

- Docker image build and push: Successful.
- Kubernetes pods: 2/2 Running.
- GitHub Actions CI workflow: Successful.
- GitHub Actions CD workflow: Successful.
- Kubernetes rollout: Successful.
- HTTPS response: HTTP/1.1 200 OK.

## 5. GitHub Repository

https://github.com/Dinesh1727/wisecow

## 6. Conclusion

Successfully containerised and deployed the Wisecow application on Kubernetes with automated Continuous Integration and Continuous Deployment. Implemented TLS encryption using NGINX Ingress and verified successful HTTPS communication.

**Note:** The TLS certificate is self-signed and intended for local assessment demonstration purposes.
