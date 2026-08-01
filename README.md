### DevOps Project ###

## Project Overview

This project demonstrates a complete CI/CD pipeline using:

- GitHub
- Jenkins
- Docker
- Kubernetes
- Terraform
- AWS

---

## Project Structure

```
aws-devops-project/
├── Dockerfile
├── Jenkinsfile
├── README.md
├── src/
├── terraform/
└── k8s/
```

---

## Technologies

- Python Flask
- Docker
- Jenkins
- Kubernetes
- Terraform
- AWS EC2
- Docker Hub

---

## Build Docker Image

```bash
docker build -t flask-app .
```

Run Container

```bash
docker run -d -p 5000:5000 flask-app
```

---

## Terraform

```bash
cd terraform

terraform init

terraform plan

terraform apply
```

---

## Kubernetes

```bash
kubectl apply -f k8s/
```

---

## Jenkins Pipeline

1. Pull source code from GitHub
2. Build Docker image
3. Push image to Docker Hub
4. Deploy application to Kubernetes

---

## Application

```
http://<LoadBalancer-IP>:5000
```

---

#*# Author#*#
__Jyothi__

  
