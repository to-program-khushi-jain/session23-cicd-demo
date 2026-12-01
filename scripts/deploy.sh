
#!/bin/bash

set -e

REGION="ap-south-1"

IMAGE_URI=$(python3 -c \
"import json; print(json.load(open('/opt/session23-cicd/imageDetail.json'))['ImageURI'])")

ACCOUNT_ID=$(echo "$IMAGE_URI" | cut -d. -f1)

echo "Logging in to Amazon ECR..."

aws ecr get-login-password --region "$REGION" | \
docker login --username AWS --password-stdin \
"$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com"

echo "Pulling Docker image..."

docker pull "$IMAGE_URI"

echo "Starting application..."

docker run -d \
    --name session23-app \
    --restart unless-stopped \
    -p 80:80 \
    "$IMAGE_URI"

echo "Application deployed successfully!"
