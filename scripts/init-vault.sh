#!/bin/sh
set -e

echo "Initializing Vault..."

# Enable KV v2 secrets engine
vault secrets enable -path=secret kv-v2 2>/dev/null || echo "KV v2 already enabled"

# Write sample application secrets
vault kv put secret/app/database \
  host="db.internal.example.com" \
  port="5432" \
  username="app_user" \
  password="s3cr3t-db-p@ssw0rd" \
  dbname="production"

vault kv put secret/app/api-keys \
  stripe="sk_live_example_key_12345" \
  sendgrid="SG.example_sendgrid_key" \
  datadog="dd_api_key_example"

vault kv put secret/app/tls \
  cert="-----BEGIN CERTIFICATE-----\nMIIBxTCCAWugAwIBAgIUExample...\n-----END CERTIFICATE-----" \
  key="-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0B...\n-----END PRIVATE KEY-----"

echo "Secrets written to Vault KV v2"

# Enable AppRole auth method
vault auth enable approle 2>/dev/null || echo "AppRole already enabled"

# Create read-only policy for the app
vault policy write app-read - <<'EOF'
path "secret/data/app/*" {
  capabilities = ["read", "list"]
}
path "secret/metadata/app/*" {
  capabilities = ["list"]
}
EOF

# Create admin policy
vault policy write admin - <<'EOF'
path "secret/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}
path "sys/*" {
  capabilities = ["read", "list"]
}
path "auth/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}
EOF

# Create AppRole role for the secret-reader service
vault write auth/approle/role/secret-reader \
  token_policies="app-read" \
  token_ttl=1h \
  token_max_ttl=4h \
  secret_id_ttl=720h

# Get role_id and secret_id
ROLE_ID=$(vault read -format=json auth/approle/role/secret-reader/role-id | grep -o '"role_id":"[^"]*"' | cut -d'"' -f4)
SECRET_ID=$(vault write -format=json -f auth/approle/role/secret-reader/secret-id | grep -o '"secret_id":"[^"]*"' | cut -d'"' -f4)

# Write credentials to shared volume for the secret-reader service
mkdir -p /shared
echo "$ROLE_ID" > /shared/role_id
echo "$SECRET_ID" > /shared/secret_id

echo ""
echo "Vault initialization complete!"
echo "  KV v2 engine: secret/"
echo "  AppRole role: secret-reader"
echo "  Policy: app-read (read-only on secret/data/app/*)"
echo "  Credentials written to /shared/role_id and /shared/secret_id"
