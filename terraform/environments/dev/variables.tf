variable "vault_addr" {
  description = "Vault server address"
  type        = string
  default     = "http://localhost:8200"
}

variable "vault_token" {
  description = "Vault authentication token"
  type        = string
  sensitive   = true
  default     = "root-token"
}

variable "consul_addr" {
  description = "Consul server address"
  type        = string
  default     = "http://localhost:8500"
}
