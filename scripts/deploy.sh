#!/bin/bash

set -e

IMAGE_NAME="yourdockerhubusername/flask-app"
IMAGE_TAG="latest"

echo "==============================="
echo "Building Docker Image"
echo "==============================="

docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .

echo "==============================="
echo "Pushing Image to Docker Hub"
echo "==============================="

docker push ${IMAGE_NAME}:${IMAGE_TAG}

echo "==============================="
echo "Deploying to Kubernetes"
echo "==============================="

kubectl apply -f k8s/

echo "==============================="
echo "Updating Deployment"
echo "==============================="

kubectl set image deployment/flask-app \
flask-app=${IMAGE_NAME}:${IMAGE_TAG} \
-n devops

echo "==============================="
echo "Waiting for Rollout"
echo "==============================="

kubectl rollout status deployment/flask-app -n devops

echo "==============================="
echo "Deployment Successful"
echo "==============================="

kubectl get pods -n devops
kubectl get svc -n devops
kubectl get ingress -n devops
