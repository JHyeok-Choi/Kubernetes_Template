#!/usr/bin/env bash
set -euo pipefail

BACKEND_VERSION="${BACKEND_VERSION:-0.2.0}"

IMAGE_NAME="local/backend:${BACKEND_VERSION}"
TAR_PATH="/tmp/backend_${BACKEND_VERSION}.tar"

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BACKEND_DIR="${PROJECT_ROOT}/backend"

echo "========================================"
echo "Backend Build"
echo "========================================"
echo "Version: ${BACKEND_VERSION}"
echo "Image:   ${IMAGE_NAME}"
echo

cd "${BACKEND_DIR}"

echo "[1/3] docker build"
docker build -t "${IMAGE_NAME}" .

echo
echo "[2/3] docker save"
docker save "${IMAGE_NAME}" -o "${TAR_PATH}"

echo
echo "[3/3] import image into K3s containerd"
sudo k3s ctr -n k8s.io images import "${TAR_PATH}"

echo
echo "Backend image imported successfully:"
sudo k3s ctr -n k8s.io images list | grep "local/backend" | grep "${BACKEND_VERSION}" || true
