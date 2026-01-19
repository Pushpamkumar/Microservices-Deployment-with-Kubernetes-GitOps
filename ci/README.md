CI notes

Set up CI to build images, push to registry, and update manifests or trigger ArgoCD sync.

Typical steps:
- `docker build` images
- push to registry (ECR/GCR/DockerHub)
- update k8s manifests (image tags) or use image updater tooling
- ArgoCD will pick changes from Git and reconcile cluster
