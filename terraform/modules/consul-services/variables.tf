variable "consul_node" {
  description = "Consul node to register services on"
  type        = string
  default     = "consul-server"
}

variable "service_host" {
  description = "Host of the secret-reader service"
  type        = string
  default     = "secret-reader"
}

variable "service_port" {
  description = "Port of the secret-reader service"
  type        = number
  default     = 8081
}

variable "vault_host" {
  description = "Host of the Vault server"
  type        = string
  default     = "vault"
}

variable "vault_port" {
  description = "Port of the Vault server"
  type        = number
  default     = 8200
}

variable "log_level" {
  description = "Application log level"
  type        = string
  default     = "info"
}

variable "vault_mount_path" {
  description = "Vault KV v2 mount path"
  type        = string
  default     = "secret"
}
