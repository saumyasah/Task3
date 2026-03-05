output "grafana_url" {
  value = helm_release.kube_prometheus_stack.status
}

output "jaeger_query_url" {
  value = helm_release.jaeger.status
}