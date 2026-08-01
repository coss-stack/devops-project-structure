#!/bin/bash

set -e

echo "==============================="
echo "Updating the server..."
echo "==============================="

sudo apt update -y
sudo apt upgrade -y

echo "==============================="
echo "Installing Docker..."
echo "==============================="

sudo apt install -y docker.io

sudo systemctl enable docker
sudo systemctl start docker

sudo usermod -aG docker ubuntu

echo "==============================="
echo "Installing Git..."
echo "==============================="

sudo apt install -y git

echo "==============================="
echo "Installing Java (Jenkins)..."
echo "==============================="

sudo apt install -y openjdk-17-jdk

echo "==============================="
echo "Installing kubectl..."
echo "==============================="

curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

chmod +x kubectl

sudo mv kubectl /usr/local/bin/

echo "==============================="
echo "Installing AWS CLI..."
echo "==============================="

curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

sudo apt install unzip -y

unzip awscliv2.zip

sudo ./aws/install

echo "==============================="
echo "Installed Versions"
echo "==============================="

docker --version
git --version
java -version
kubectl version --client
aws --version

echo "===================================="
echo "Installation Completed Successfully"
echo "===================================="
