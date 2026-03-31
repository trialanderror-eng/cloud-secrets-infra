terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
  }
}

# Enable KV v2 secrets engine
resource "vault_mount" "kv" {
  path        = var.mount_path
  type        = "kv"
  options     = { version = "2" }
  description = "KV v2 secrets engine for application secrets"
}

# Database credentials
resource "vault_kv_secret_v2" "database" {
  mount = vault_mount.kv.path
  name  = "app/database"
  data_json = jsonencode({
    host     = var.db_host
    port     = var.db_port
    username = var.db_username
    password = var.db_password
    dbname   = var.db_name
  })
}

# API keys
resource "vault_kv_secret_v2" "api_keys" {
  mount = vault_mount.kv.path
  name  = "app/api-keys"
  data_json = jsonencode({
    stripe   = var.stripe_key
    sendgrid = var.sendgrid_key
    datadog  = var.datadog_key
  })
}
