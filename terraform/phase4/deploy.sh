#!/bin/bash
set -e

AWS_REGION="us-east-1"
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
ECR_URL="$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/student-records-app"

echo "=== Login ECR ==="
aws ecr get-login-password --region $AWS_REGION | \
  docker login --username AWS --password-stdin "$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com"

echo "=== Build image ==="
docker build -t student-records-app:latest .

echo "=== Tag image ==="
docker tag student-records-app:latest "$ECR_URL:latest"

echo "=== Push image ==="
docker push "$ECR_URL:latest"

echo "=== Done ==="
echo "Image disponible : $ECR_URL:latest"
