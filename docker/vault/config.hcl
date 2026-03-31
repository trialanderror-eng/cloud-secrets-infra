# Production Vault Configuration Reference
# This configuration is NOT used by docker-compose (which runs in dev mode).
# It demonstrates a production-ready Vault setup with file storage and TLS.

storage "file" {
  path = "/vault/data"
}

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = false

  tls_cert_file = "/vault/tls/tls.crt"
  tls_key_file  = "/vault/tls/tls.key"
}

# Auto-unseal using AWS KMS (production pattern)
# seal "awskms" {
#   region     = "us-east-1"
#   kms_key_id = "alias/vault-unseal-key"
# }

# Transit auto-unseal (alternative pattern)
# seal "transit" {
#   address         = "https://vault-transit.internal:8200"
#   token           = "s.transit-token"
#   disable_renewal = false
#   key_name        = "autounseal"
#   mount_path      = "transit/"
# }

api_addr     = "https://vault.internal:8200"
cluster_addr = "https://vault.internal:8201"

ui = true

telemetry {
  prometheus_retention_time = "30s"
  disable_hostname          = true
}
