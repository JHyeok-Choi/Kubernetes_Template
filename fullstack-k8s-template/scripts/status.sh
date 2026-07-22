#!/usr/bin/env bash
set -euo pipefail

echo "========================================"
echo "Cluster Nodes"
echo "========================================"
kubectl get nodes -o wide

echo
echo "========================================"
echo "All Pods"
echo "========================================"
kubectl get pods -A -o wide

echo
echo "========================================"
echo "App Resources"
echo "========================================"
kubectl -n app get deploy,svc,ingress,pod -o wide || true

echo
echo "========================================"
echo "Database Resources"
echo "========================================"
kubectl -n database get all || true
kubectl -n database get pvc || true

echo
echo "========================================"
echo "Ingress Test"
echo "========================================"
curl -sS -I http://frontend.lab | head -n 1 || true
curl -sS -I http://api.lab | head -n 1 || true

echo
echo "========================================"
echo "API Test"
echo "========================================"
curl -sS http://api.lab/health || true
echo
curl -sS http://api.lab/api/hello || true
echo
curl -sS http://api.lab/api/users || true
echo
