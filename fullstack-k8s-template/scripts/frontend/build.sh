#!/usr/bin/env bash
set -euo pipefail

FRONTEND_VERSION="${FRONTEND_VERSION:-0.3.0}"
VITE_API_BASE_URL="${VITE_API_BASE_URL:-http://api.lab}"

IMAGE_NAME="local/frontend:${FRONTEND_VERSION}"
TAR_PATH="/tmp/frontend_${FRONTEND_VERSION}.tar"

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
FRONTEND_DIR="${PROJECT_ROOT}/frontend"

echo "========================================"
echo "Frontend Build"
echo "========================================"
echo "Version: ${FRONTEND_VERSION}"
echo "API URL: ${VITE_API_BASE_URL}"
echo "Image:   ${IMAGE_NAME}"
echo

cd "${FRONTEND_DIR}"

echo "[1/4] npm build test"
npm run build

echo
echo "[2/4] docker build"
docker build \
  --build-arg VITE_API_BASE_URL="${VITE_API_BASE_URL}" \
  -t "${IMAGE_NAME}" .

echo
echo "[3/4] docker save"
docker save "${IMAGE_NAME}" -o "${TAR_PATH}"

echo
echo "[4/4] import image into K3s containerd"
sudo k3s ctr -n k8s.io images import "${TAR_PATH}"

echo
echo "Frontend image imported successfully:"
sudo k3s ctr -n k8s.io images list | grep "local/frontend" | grep "${FRONTEND_VERSION}" || true
