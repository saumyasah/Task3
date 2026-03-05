resource "helm_release" "kube_prometheus_stack" {
  name       = "kube-prom-stack"
  namespace  = kubernetes_namespace.observability.metadata[0].name
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = "82.8.0"
  timeout = 600
  wait    = true
  values = [
    file("${path.module}/helm-values/prometheus-values.yaml")
  ]
}