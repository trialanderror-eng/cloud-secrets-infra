terraform {
  required_providers {
    consul = {
      source  = "hashicorp/consul"
      version = "~> 2.0"
    }
  }
}

# Register the secret-reader service
resource "consul_service" "secret_reader" {
  name = "secret-reader"
  node = var.consul_node
  port = var.service_port
  tags = ["go", "vault-integrated", "v1"]

  check {
    check_id                          = "secret-reader-health"
    name                              = "HTTP Health Check"
    http                              = "http://${var.service_host}:${var.service_port}/health"
    interval                          = "10s"
    timeout                           = "3s"
    deregister_critical_service_after = "30s"
  }
}

# Register Vault as a service in Consul
resource "consul_service" "vault" {
  name = "vault"
  node = var.consul_node
  port = var.vault_port
  tags = ["infrastructure", "secrets"]

  check {
    check_id = "vault-health"
    name     = "Vault Health Check"
    http     = "http://${var.vault_host}:${var.vault_port}/v1/sys/health"
    interval = "15s"
    timeout  = "5s"
  }
}

# KV entry for non-sensitive configuration
resource "consul_keys" "app_config" {
  key {
    path  = "config/secret-reader/log_level"
    value = var.log_level
  }

  key {
    path  = "config/secret-reader/vault_mount"
    value = var.vault_mount_path
  }
}
