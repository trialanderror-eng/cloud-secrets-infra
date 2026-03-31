output "secret_reader_service_id" {
  description = "Consul service ID for secret-reader"
  value       = consul_service.secret_reader.id
}
