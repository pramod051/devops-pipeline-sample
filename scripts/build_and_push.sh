
#!/usr/bin/env bash
set -euo pipefail
: "${DOCKERHUB_USERNAME:?Set DOCKERHUB_USERNAME}"
APP_NAME="${APP_NAME:-flask-hello}"
IMAGE="$DOCKERHUB_USERNAME/$APP_NAME"

docker build -t "$IMAGE:latest" ./app
docker push "$IMAGE:latest"
echo "Pushed $IMAGE:latest"
