#!/usr/bin/env bash
set -euo pipefail

echo "Starting stack for verification..."
docker compose up -d

echo "Waiting for placeholder page on http://localhost:8080/health-placeholder.html ..."
for i in {1..60}; do
  if curl -fsS http://localhost:8080/health-placeholder.html | grep -q "WORDPRESS_PLACEHOLDER_OK"; then
    echo "SUCCESS: WordPress placeholder is reachable at http://localhost:8080/health-placeholder.html"
    exit 0
  fi
  sleep 2
done

echo "FAILED: Placeholder endpoint did not become reachable in time."
echo "Check logs with: ./scripts/logs.sh"
exit 1