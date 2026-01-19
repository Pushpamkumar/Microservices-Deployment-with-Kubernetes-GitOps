This folder contains a Terraform skeleton for provisioning AWS resources (EKS, networking, ECR).

It is intentionally minimal — fill provider configuration and consider using the official EKS module.

Example flow:

1. Configure `~/.aws/credentials` or environment variables.
2. Review and adapt `main.tf` and `variables.tf`.
3. `terraform init`, `terraform plan`, `terraform apply`.

Important: Do not store AWS credentials in Git.
