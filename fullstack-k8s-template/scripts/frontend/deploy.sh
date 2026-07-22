#!/usr/bin/env bash
set -euo pipefail

FRONTEND_VERSION="${FRONTEND_VERSION:-0.3.0}"
IMAGE_NAME="local/frontend:${FRONTEND_VERSION}"

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "========================================"
echo "Frontend Deploy"
echo "========================================"
echo "Image: ${IMAGE_NAME}"
echo

cd "${PROJECT_ROOT}"

echo "[1/4] ensure namespace"
kubectl get namespace app >/dev/null 2>&1 || kubectl create namespace app

echo
echo "[2/4] apply frontend service and ingress"
kubectl apply -f k8s/frontend/service.yaml
kubectl apply -f k8s/frontend/ingress.yaml

echo
echo "[3/4] apply deployment"
sed -i "s|image: local/frontend:[^[:space:]]*|image: ${IMAGE_NAME}|" k8s/frontend/deployment.yaml
kubectl apply -f k8s/frontend/deployment.yaml

echo
echo "[4/4] set image and wait rollout"
kubectl -n app set image deployment/frontend frontend="${IMAGE_NAME}"
kubectl -n app rollout status deployment/frontend

echo
echo "Frontend deployed successfully."
kubectl -n app get deploy,svc,ingress,pod -l app=frontend -o wide || true
