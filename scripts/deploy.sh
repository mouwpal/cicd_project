#!/bin/bash

set -e

echo "Starting deployment..."

aws ecr get-login-password --region ap-south-1 | docker login --username AWS --password-stdin 409326484272.dkr.ecr.ap-south-1.amazonaws.com

docker pull 409326484272.dkr.ecr.ap-south-1.amazonaws.com/devops-app:latest

docker stop mouw || true
docker rm mouw || true

docker run -d \
  --restart unless-stopped \
  -p 5000:5000 \
  --name mouw \
  409326484272.dkr.ecr.ap-south-1.amazonaws.com/devops-app:latest

echo "Deployment completed successfully!"
