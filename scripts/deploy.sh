
#!/usr/bin/env bash
set -euo pipefail
NAMESPACE="devops-demo"
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl -n $NAMESPACE rollout status deploy/flask-hello
kubectl -n $NAMESPACE get svc
