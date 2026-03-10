#!/usr/bin/env bash
set -euo pipefail

echo "Removing containers and volumes..."
docker compose down -v

echo "Starting fresh stack..."
docker compose up -d

echo ""
echo "Environment reset complete."
echo "Open: http://localhost:8080"