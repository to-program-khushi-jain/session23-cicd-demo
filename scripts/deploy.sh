
#!/bin/bash

set -e

REGION="ap-south-1"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE_DETAIL_FILE="$SCRIPT_DIR/../imageDetail.json"

IMAGE_URI=$(python3 -c \
"import json; print(json.load(open('$IMAGE_DETAIL_FILE'))['ImageURI'])")

ACCOUNT_ID=$(echo "$IMAGE_URI" | cut -d. -f1)

echo "Logging in to Amazon ECR..."

aws ecr get-login-password --region "$REGION" | \
docker login --username AWS --password-stdin \
"$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com"

echo "Pulling latest Docker image..."

docker pull "$IMAGE_URI"

echo "Stopping existing container if it exists..."

docker stop session23-app || true
docker rm session23-app || true

echo "Starting updated application..."

docker run -d \
    --name session23-app \
    --restart unless-stopped \
    -p 80:80 \
    "$IMAGE_URI"

echo "Application deployed successfully!"
