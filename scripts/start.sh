#!/usr/bin/env bash
set -euo pipefail

echo "Starting WordPress stack..."
docker compose up -d

echo ""
echo "WordPress should be available at: http://localhost:8080"
echo "Placeholder endpoint: http://localhost:8080/health-placeholder.html"
echo "cPanel-like admin: http://localhost:8081"

# In Codespaces, forwarded HTTPS URLs are usually the most reliable way to open services.
if [[ -n "${CODESPACE_NAME:-}" && -n "${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-}" ]]; then
	echo ""
	echo "Codespaces URLs:"
	echo "WordPress: https://${CODESPACE_NAME}-8080.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
	echo "Placeholder: https://${CODESPACE_NAME}-8080.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/health-placeholder.html"
	echo "cPanel-like admin: https://${CODESPACE_NAME}-8081.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
fi

echo "Use 'docker compose ps' to check status."