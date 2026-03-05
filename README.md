# AKS Observability Stack with Terraform

This project provisions a complete observability stack on **Azure Kubernetes Service (AKS)** using Terraform and Helm.

It deploys:

* **Prometheus** (metrics collection)
* **Grafana** (visualization)
* **Loki** (log aggregation)
* **Promtail** (log shipping)
* **Jaeger** (distributed tracing)

All components are deployed into a dedicated `observability` namespace.

---

## Architecture Overview

| Component             | Purpose                                    |
| --------------------- | ------------------------------------------ |
| kube-prometheus-stack | Deploys Prometheus, Alertmanager, Grafana  |
| Loki                  | Centralized log storage                    |
| Promtail              | Collects logs from nodes and sends to Loki |
| Jaeger                | Distributed tracing                        |
| Terraform             | Infrastructure as Code                     |
| Helm                  | Kubernetes package manager                 |

---

## Technologies Used

* Terraform
* Helm Provider
* Kubernetes Provider
* Azure Kubernetes Service (AKS)
* Prometheus
* Grafana
* Loki
* Jaeger

---

## Prerequisites

* Azure Subscription
* AKS Cluster created
* `kubectl` configured
* `terraform` installed (v1.3+ recommended)
* `helm` installed

---

## Deployment Steps

### 1️⃣ Initialize Terraform

```
terraform init
```

---

### 2️⃣ Validate Configuration

```
terraform validate
```

---

### 3️⃣ Apply Infrastructure

```
terraform apply
```

Type `yes` when prompted.

---

## Verify Deployment

Check namespace:

```
kubectl get ns
```

Check pods:

```
kubectl get pods -n observability
```

All pods should be in `Running` state.

---

## Accessing Services

### Grafana

Port-forward:

```
kubectl port-forward svc/kube-prom-stack-grafana 3000:80 -n observability
```

Open:

```
http://localhost:3000
```

---

### Jaeger UI

```
kubectl get svc -n observability
```

If `LoadBalancer` is enabled, use the external IP.

---

## Important Configuration Notes

* Loki datasource auto-provisioning is disabled to prevent Grafana default datasource conflicts.
* Prometheus retention is set to 3 days.
* Loki persistence is enabled (10Gi PVC).
* Grafana is deployed only via kube-prometheus-stack.

---

## Troubleshooting

### Helm release stuck or failed

Check pod logs:

```
kubectl logs -n observability <pod-name>
```

### Grafana datasource conflict error

Ensure only one datasource is marked as default.

---

## Destroy Infrastructure

```
terraform destroy
```

---

## Future Improvements

* Ingress with TLS
* Azure LoadBalancer for Grafana
* Persistent storage using Azure Managed Disks
* Slack / Teams alert integration
* Remote backend for Terraform state
* Production-grade Loki (distributed mode)

---

