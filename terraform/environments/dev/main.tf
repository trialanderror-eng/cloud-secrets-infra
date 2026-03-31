module "vault_policies" {
  source = "../../modules/vault-policies"
}

module "vault_secrets" {
  source = "../../modules/vault-secrets"

  mount_path = "secret"
}

module "consul_services" {
  source = "../../modules/consul-services"

  service_host     = "secret-reader"
  service_port     = 8081
  vault_host       = "vault"
  vault_port       = 8200
  vault_mount_path = module.vault_secrets.mount_path
}
