output "app_read_policy_name" {
  description = "Name of the app read-only policy"
  value       = vault_policy.app_read.name
}

output "admin_policy_name" {
  description = "Name of the admin policy"
  value       = vault_policy.admin.name
}
