# Microservices Demo: Docker + Kubernetes + GitOps + Terraform + Monitoring

This repository is a scaffold demonstrating a real-world microservices deployment:

- Two simple Flask microservices (`service-a`, `service-b`) with Dockerfiles
- Kubernetes manifests for Deployments and Services
- ArgoCD Application manifests for GitOps
- Terraform skeleton to provision AWS resources (EKS) — fill provider creds
- Monitoring notes and sample configs for Prometheus, Grafana and Loki

Use this as a starting point to implement on a larger application.

Quick start (local/dev):

1. Build Docker images locally:

   - `make build-images`

2. Apply Kubernetes manifests to your cluster:

   - `kubectl apply -f k8s/namespace.yaml`
   - `kubectl apply -f k8s/service-a-deployment.yaml`
   - `kubectl apply -f k8s/service-b-deployment.yaml`

3. Install monitoring via Helm (suggested): kube-prometheus-stack and Loki chart.

Cloud deployment:

- Use `terraform/` to provision EKS (configure AWS credentials first), then push images to ECR and update manifests or use a CI pipeline to deploy via ArgoCD.

See folders for details.
