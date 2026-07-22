.RECIPEPREFIX := >

FRONTEND_VERSION ?= 0.3.0
BACKEND_VERSION ?= 0.2.0
VITE_API_BASE_URL ?= http://api.lab
TAIL_LINES ?= 100

.PHONY: help
help:
> @echo ""
> @echo "Fullstack K8s Template Commands"
> @echo ""
> @echo "Usage:"
> @echo "  make status"
> @echo "  make test"
> @echo "  make database-apply"
> @echo "  make frontend-build"
> @echo "  make frontend-deploy"
> @echo "  make backend-build"
> @echo "  make backend-deploy"
> @echo "  make deploy-all"
> @echo "  make logs"
> @echo "  make frontend-logs"
> @echo "  make backend-logs"
> @echo "  make postgres-logs"
> @echo ""
> @echo "Version override examples:"
> @echo "  make frontend-deploy FRONTEND_VERSION=0.4.0"
> @echo "  make backend-deploy BACKEND_VERSION=0.3.0"
> @echo ""

.PHONY: status
status:
> ./scripts/status.sh

.PHONY: test
test:
> curl -sS -w "\n" http://frontend.lab/health
> @echo ""
> curl -sS -w "\n" http://api.lab/health
> @echo ""
> curl -sS -w "\n" http://api.lab/api/hello
> @echo ""
> curl -sS -w "\n" http://api.lab/api/users
> @echo ""

.PHONY: database-apply
database-apply:
> ./scripts/database-apply.sh

.PHONY: frontend-build
frontend-build:
> FRONTEND_VERSION=$(FRONTEND_VERSION) VITE_API_BASE_URL=$(VITE_API_BASE_URL) ./scripts/frontend/build.sh

.PHONY: frontend-deploy
frontend-deploy: frontend-build
> FRONTEND_VERSION=$(FRONTEND_VERSION) ./scripts/frontend/deploy.sh

.PHONY: backend-build
backend-build:
> BACKEND_VERSION=$(BACKEND_VERSION) ./scripts/backend/build.sh

.PHONY: backend-deploy
backend-deploy: backend-build
> BACKEND_VERSION=$(BACKEND_VERSION) ./scripts/backend/deploy.sh

.PHONY: deploy-all
deploy-all: database-apply backend-deploy frontend-deploy
> @echo "All applications deployed."

.PHONY: logs
logs:
> TAIL_LINES=$(TAIL_LINES) ./scripts/logs.sh all

.PHONY: frontend-logs
frontend-logs:
> TAIL_LINES=$(TAIL_LINES) ./scripts/logs.sh frontend

.PHONY: backend-logs
backend-logs:
> TAIL_LINES=$(TAIL_LINES) ./scripts/logs.sh backend

.PHONY: postgres-logs
postgres-logs:
> TAIL_LINES=$(TAIL_LINES) ./scripts/logs.sh postgres

.PHONY: ingress-logs
ingress-logs:
> TAIL_LINES=$(TAIL_LINES) ./scripts/logs.sh ingress

.PHONY: restart-frontend
restart-frontend:
> kubectl -n app rollout restart deployment/frontend
> kubectl -n app rollout status deployment/frontend

.PHONY: restart-backend
restart-backend:
> kubectl -n app rollout restart deployment/backend
> kubectl -n app rollout status deployment/backend

.PHONY: images
images:
> @echo "===== Docker images ====="
> docker images | grep -E 'local/frontend|local/backend' || true
> @echo ""
> @echo "===== K3s containerd images ====="
> sudo k3s ctr -n k8s.io images list | grep -E 'local/frontend|local/backend' || true

.PHONY: labels
labels:
> @echo "===== app namespace labels ====="
> kubectl -n app get deploy,svc,ingress --show-labels
> @echo ""
> @echo "===== database namespace labels ====="
> kubectl -n database get statefulset,svc,pod,pvc --show-labels || true
