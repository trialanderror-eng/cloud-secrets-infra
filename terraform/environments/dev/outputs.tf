output "vault_mount_path" {
  description = "Vault KV v2 mount path"
  value       = module.vault_secrets.mount_path
}

output "approle_path" {
  description = "Vault AppRole auth backend path"
  value       = module.vault_policies.approle_path
}

output "consul_service_id" {
  description = "Consul service ID for secret-reader"
  value       = module.consul_services.secret_reader_service_id
}
