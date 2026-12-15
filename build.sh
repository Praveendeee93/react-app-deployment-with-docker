
#!/bin/bash
set -e

# Docker Hub credentials must be provided through environment variables
if [ -z "$DOCKER_USERNAME" ] || [ -z "$DOCKER_PASS" ]; then
    echo "Docker credentials are missing!"
    exit 1
fi

# Login to Docker Hub
echo "$DOCKER_PASS" | docker login -u "$DOCKER_USERNAME" --password-stdin

# Remove existing container if present
docker rm -f react 2>/dev/null || true

# Build Docker image using lowercase dockerfile
docker build -f dockerfile -t 11react-ci/cd .

# Tag image for Docker Hub
docker tag 11react-ci/cd:latest "$DOCKER_USERNAME/11react-app:ci-cd"

# Push image to Docker Hub
docker push "$DOCKER_USERNAME/11react-app:ci-cd"

# Run container
docker run -d --name react -p 80:80 11react-ci/cd:latest

echo "Docker deployment completed successfully!"

