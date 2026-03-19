variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
  default     = "eucalyptus-platform-poc"
}

variable "gcp_region" {
  description = "GCP region for resources"
  type        = string
  default     = "europe-west2"
}

variable "environment" {
  description = "Environment name (dev/staging/prod)"
  type        = string
  default     = "dev"
}

variable "gke_min_nodes" {
  description = "Minimum number of GKE nodes"
  type        = number
  default     = 1
}

variable "gke_max_nodes" {
  description = "Maximum number of GKE nodes (autoscaling)"
  type        = number
  default     = 5
}
