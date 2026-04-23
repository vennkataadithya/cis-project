#!/bin/bash

# EC2 Deployment Script for Unified Monitoring Dashboard
# Run this on your EC2 instance after SSH connection

echo "Updating system..."
sudo yum update -y

echo "Installing Docker..."
sudo yum install -y docker
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ubuntu

echo "Installing Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

echo "Cloning repository..."
git clone https://github.com/Daripellishivaganesh/Unified-Monitoring-Dashboard.git
cd Unified-Monitoring-Dashboard

echo "Building and running containers..."
docker-compose up -d

echo "Checking status..."
docker-compose ps

echo "Deployment complete! Access at http://<your-elastic-ip>:8080"
echo "To view logs: docker-compose logs"
echo "To stop: docker-compose down"