variable "region" {
  default = "us-east-1"
}

variable "cluster_name" {
  description = "EKS Cluster name"
  type        = string
}

variable "slack_webhook_url" {
  description = "Slack webhook for Alertmanager"
  type        = string
  sensitive   = true
}