variable "mount_path" {
  description = "Path to mount the KV v2 secrets engine"
  type        = string
  default     = "secret"
}

variable "db_host" {
  description = "Database host"
  type        = string
  default     = "db.internal.example.com"
}

variable "db_port" {
  description = "Database port"
  type        = string
  default     = "5432"
}

variable "db_username" {
  description = "Database username"
  type        = string
  default     = "app_user"
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
  default     = "s3cr3t-db-p@ssw0rd"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "production"
}

variable "stripe_key" {
  description = "Stripe API key"
  type        = string
  sensitive   = true
  default     = "sk_live_example_key_12345"
}

variable "sendgrid_key" {
  description = "SendGrid API key"
  type        = string
  sensitive   = true
  default     = "SG.example_sendgrid_key"
}

variable "datadog_key" {
  description = "Datadog API key"
  type        = string
  sensitive   = true
  default     = "dd_api_key_example"
}
