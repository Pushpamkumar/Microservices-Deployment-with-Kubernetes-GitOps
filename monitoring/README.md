Monitoring setup notes

- Prometheus + Grafana: recommended install via Helm with the `kube-prometheus-stack` chart.
- Loki: use the `grafana/loki-stack` chart for centralized logs.

Example (helm):

```
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

# Install prometheus+grafana
helm install prometheus prometheus-community/kube-prometheus-stack -n monitoring --create-namespace

# Install loki
helm install loki grafana/loki-stack -n monitoring
```

After install, configure Grafana datasources (Prometheus + Loki) and import dashboards.
