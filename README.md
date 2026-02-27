# Infrastructure Configs

Infrastructure as Code configurations for our production environment.

## Structure
- `terraform/` - AWS infrastructure provisioning
- `docker/` - Container configurations
- `k8s/` - Kubernetes manifests

## Usage
```bash
cd terraform && terraform init && terraform plan
cd docker && docker-compose up -d
kubectl apply -f k8s/
```
