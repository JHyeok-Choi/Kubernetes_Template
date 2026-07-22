#!/usr/bin/env bash
set -euo pipefail

BACKEND_VERSION="${BACKEND_VERSION:-0.2.0}"
IMAGE_NAME="local/backend:${BACKEND_VERSION}"

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

echo "========================================"
echo "Backend Deploy"
echo "========================================"
echo "Image: ${IMAGE_NAME}"
echo

cd "${PROJECT_ROOT}"

echo "[1/6] ensure namespace"
kubectl get namespace app >/dev/null 2>&1 || kubectl create namespace app

echo
echo "[2/6] apply backend config and secret"
kubectl apply -f k8s/backend/configmap.yaml
kubectl apply -f k8s/backend/secret-db.yaml

echo
echo "[3/6] apply backend service and ingress"
kubectl apply -f k8s/backend/service.yaml
kubectl apply -f k8s/backend/ingress.yaml

echo
echo "[4/6] apply deployment"
sed -i "s|image: local/backend:[^[:space:]]*|image: ${IMAGE_NAME}|" k8s/backend/deployment.yaml
kubectl apply -f k8s/backend/deployment.yaml

echo
echo "[5/6] set image"
kubectl -n app set image deployment/backend backend="${IMAGE_NAME}"

echo
echo "[6/6] wait rollout"
kubectl -n app rollout status deployment/backend

echo
echo "Backend deployed successfully."
kubectl -n app get deploy,svc,ingress,pod -l app=backend -o wide || true
