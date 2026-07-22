#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-all}"
TAIL_LINES="${TAIL_LINES:-100}"

case "${TARGET}" in
  frontend)
    echo "===== frontend logs ====="
    kubectl -n app logs -l app=frontend --tail="${TAIL_LINES}" -f
    ;;

  backend)
    echo "===== backend logs ====="
    kubectl -n app logs -l app=backend --tail="${TAIL_LINES}" -f
    ;;

  postgres)
    echo "===== postgres logs ====="
    kubectl -n database logs postgres-0 --tail="${TAIL_LINES}" -f
    ;;

  ingress)
    echo "===== ingress-nginx logs ====="
    kubectl -n ingress-nginx logs -l app.kubernetes.io/component=controller --tail="${TAIL_LINES}" -f
    ;;

  all)
    echo "===== frontend logs ====="
    kubectl -n app logs -l app=frontend --tail="${TAIL_LINES}" || true

    echo
    echo "===== backend logs ====="
    kubectl -n app logs -l app=backend --tail="${TAIL_LINES}" || true

    echo
    echo "===== postgres logs ====="
    kubectl -n database logs postgres-0 --tail="${TAIL_LINES}" || true
    ;;

  *)
    echo "Unknown log target: ${TARGET}"
    echo "Usage:"
    echo "  ./scripts/logs.sh frontend"
    echo "  ./scripts/logs.sh backend"
    echo "  ./scripts/logs.sh postgres"
    echo "  ./scripts/logs.sh ingress"
    echo "  ./scripts/logs.sh all"
    exit 1
    ;;
esac
