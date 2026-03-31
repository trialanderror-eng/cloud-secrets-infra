terraform {
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
  }
}

# AppRole auth method
resource "vault_auth_backend" "approle" {
  type = "approle"
}

# Read-only policy for application secrets
resource "vault_policy" "app_read" {
  name   = "app-read"
  policy = <<-EOT
    path "secret/data/app/*" {
      capabilities = ["read", "list"]
    }
    path "secret/metadata/app/*" {
      capabilities = ["list"]
    }
  EOT
}

# Admin policy for infrastructure management
resource "vault_policy" "admin" {
  name   = "admin"
  policy = <<-EOT
    path "secret/*" {
      capabilities = ["create", "read", "update", "delete", "list"]
    }
    path "sys/*" {
      capabilities = ["read", "list"]
    }
    path "auth/*" {
      capabilities = ["create", "read", "update", "delete", "list"]
    }
  EOT
}

# AppRole role for the secret-reader service
resource "vault_approle_auth_backend_role" "secret_reader" {
  backend        = vault_auth_backend.approle.path
  role_name      = "secret-reader"
  token_policies = [vault_policy.app_read.name]
  token_ttl      = 3600
  token_max_ttl  = 14400
}

output "approle_path" {
  value = vault_auth_backend.approle.path
}

output "role_name" {
  value = vault_approle_auth_backend_role.secret_reader.role_name
}
