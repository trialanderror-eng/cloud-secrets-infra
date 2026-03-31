.PHONY: up down demo build validate fmt

up:
	docker compose up -d --build

down:
	docker compose down -v

demo:
	./scripts/demo.sh

build:
	cd services/secret-reader && go build -o ../../bin/secret-reader .

validate:
	cd terraform/environments/dev && terraform init -backend=false && terraform validate

fmt:
	terraform fmt -recursive terraform/
