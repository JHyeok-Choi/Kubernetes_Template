#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "========================================"
echo "Database Apply"
echo "========================================"

cd "${PROJECT_ROOT}"

echo "[1/5] namespace"
kubectl apply -f k8s/database/namespace.yaml

echo
echo "[2/5] secret"
kubectl apply -f k8s/database/secret.yaml

echo
echo "[3/5] initdb configmap"
kubectl apply -f k8s/database/configmap-initdb.yaml

echo
echo "[4/5] service"
kubectl apply -f k8s/database/service.yaml

echo
echo "[5/5] statefulset"
kubectl apply -f k8s/database/statefulset.yaml

echo
echo "Waiting for PostgreSQL rollout..."
kubectl -n database rollout status statefulset/postgres

echo
echo "Database resources:"
kubectl -n database get pod,svc,pvc
