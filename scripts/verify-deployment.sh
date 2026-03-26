#!/usr/bin/env bash
# Simple verification script for the deployment
# Usage: ./verify-deployment.sh [FRONTEND_URL] [BACKEND_URL]
FRONTEND_URL=${1:-http://localhost}
BACKEND_URL=${2:-http://localhost:8080}

echo "Checking backend health at $BACKEND_URL/api/health"
set -e
HTTP_BACKEND=$(curl -s -o /dev/null -w "%{http_code}" "$BACKEND_URL/api/health" || true)
if [ "$HTTP_BACKEND" = "200" ]; then
  echo "Backend health OK (200)"
else
  echo "Backend health check returned $HTTP_BACKEND"
fi

echo "Checking frontend root at $FRONTEND_URL/"
HTTP_FRONTEND=$(curl -s -o /dev/null -w "%{http_code}" "$FRONTEND_URL/" || true)
if [ "$HTTP_FRONTEND" = "200" ]; then
  echo "Frontend served (200)"
else
  echo "Frontend check returned $HTTP_FRONTEND"
fi

echo "Optional: perform a demo API GET"
# Example endpoint - change to your own
DEMO=$(curl -s "$BACKEND_URL/api/students" || true)
echo "GET /api/students -> $DEMO"

exit 0
