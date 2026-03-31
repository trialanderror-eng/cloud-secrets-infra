#!/bin/bash
set -e

echo "=== Cloud Secrets Infrastructure Demo ==="
echo ""

echo "1. Starting services..."
docker compose up -d --build
echo "   Waiting for services to be ready..."
sleep 10

echo ""
echo "2. Checking Vault health..."
curl -s http://localhost:8200/v1/sys/health | python3 -m json.tool

echo ""
echo "3. Checking Consul services..."
curl -s http://localhost:8500/v1/catalog/services | python3 -m json.tool

echo ""
echo "4. Checking secret-reader health..."
curl -s http://localhost:8081/health | python3 -m json.tool

echo ""
echo "5. Reading secrets (masked)..."
curl -s http://localhost:8081/secrets | python3 -m json.tool

echo ""
echo "6. Consul service registration..."
curl -s http://localhost:8500/v1/agent/services | python3 -m json.tool

echo ""
echo "=== Demo complete! ==="
echo ""
echo "Useful endpoints:"
echo "  Vault UI:        http://localhost:8200 (token: root-token)"
echo "  Consul UI:       http://localhost:8500"
echo "  Secret Reader:   http://localhost:8081/health"
echo ""
echo "Cleanup: docker compose down -v"
