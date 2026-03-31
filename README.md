# cloud-secrets-infra

[![CI](https://github.com/olujuwondare/cloud-secrets-infra/actions/workflows/ci.yml/badge.svg)](https://github.com/olujuwondare/cloud-secrets-infra/actions/workflows/ci.yml)

Infrastructure-as-code project demonstrating HashiCorp Vault and Consul integration with a Go microservice. Manages secrets, policies, and service discovery using Terraform modules and Docker Compose.

## Architecture

```
┌────────────────────────────────────────────────────┐
│                  Docker Compose                     │
│                                                     │
│  ┌──────────┐    ┌──────────┐    ┌───────────────┐ │
│  │  Consul   │    │  Vault   │    │ secret-reader │ │
│  │  (8500)   │    │  (8200)  │    │   (8081)      │ │
│  └─────┬────┘    └────┬─────┘    └───┬───────────┘ │
│        │              │              │              │
│        │   service    │  AppRole     │  read        │
│        │◄─register────┤  auth ──────►│  secrets     │
│        │              │              │              │
│  └─────┴──────────────┴──────────────┴─────────────┘│
│                                                     │
│  Terraform Modules:                                 │
│    vault-policies  → AppRole, read/admin policies   │
│    vault-secrets   → KV v2 engine, seed data        │
│    consul-services → Service registration, health   │
└────────────────────────────────────────────────────┘
```

## Features

- **Vault KV v2** secrets engine with database credentials, API keys, and TLS certs
- **AppRole authentication** for machine-to-machine secret access
- **Vault policies** with least-privilege (read-only app, admin)
- **Consul service discovery** with HTTP health checks
- **Terraform modules** for repeatable infrastructure provisioning
- **Go microservice** that authenticates via AppRole and reads secrets
- **Production-ready Vault config** reference with auto-unseal patterns
- **Docker Compose** for one-command local development

## Quick Start

```bash
# Start everything
docker compose up -d --build

# Run the full demo
make demo

# Or manually:
curl http://localhost:8081/health    # Service health
curl http://localhost:8081/secrets   # Masked secret keys
```

## Endpoints

| Service | URL | Description |
|---------|-----|-------------|
| Vault UI | http://localhost:8200 | Token: `root-token` |
| Consul UI | http://localhost:8500 | Service catalog |
| Secret Reader Health | http://localhost:8081/health | Dependency checks |
| Secret Reader Secrets | http://localhost:8081/secrets | Masked secret keys |

## Terraform Modules

### vault-policies
Creates AppRole auth backend, read-only and admin policies, and the `secret-reader` role.

### vault-secrets
Enables KV v2 secrets engine, seeds database credentials and API keys.

### consul-services
Registers the secret-reader and Vault services with Consul, sets up health checks and KV config.

### Usage

```bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

## Project Structure

```
terraform/
  modules/
    vault-policies/      AppRole auth, policies
    vault-secrets/       KV v2 engine, seed secrets
    consul-services/     Service registration, health checks
  environments/
    dev/                 Root module composing all modules
docker/
  vault/config.hcl       Production Vault config reference
  consul/config.json     Consul agent config
services/
  secret-reader/         Go service: AppRole auth, read secrets, Consul registration
scripts/
  init-vault.sh          Bootstrap Vault (KV v2, AppRole, seed secrets)
  demo.sh                End-to-end demo
```

## Development

```bash
make up          # Start Docker Compose
make down        # Stop and clean up
make demo        # Run end-to-end demo
make build       # Build Go service
make validate    # Validate Terraform
make fmt         # Format Terraform files
```

## License

MIT
