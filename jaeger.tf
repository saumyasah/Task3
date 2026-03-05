resource "helm_release" "jaeger" {
  name       = "jaeger"
  namespace  = kubernetes_namespace.observability.metadata[0].name
  repository = "https://jaegertracing.github.io/helm-charts"
  chart      = "jaeger"

  values = [
    file("${path.module}/helm-values/jaeger-values.yaml")
  ]
}