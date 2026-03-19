# Cloud IAM policies with least-privilege access
# Demonstrates security controls required by Eucalyptus role

resource "google_project_iam_custom_role" "platform_developer" {
  role_id     = "platformDeveloper"
  title       = "Platform Developer"
  description = "Least-privilege role for platform developers"
  permissions = [
    "compute.instances.get",
    "compute.instances.list",
    "container.clusters.get",
    "container.pods.get",
  ]
}

# Service account for GKE workloads
resource "google_service_account" "gke_workload" {
  account_id   = "gke-workload-sa"
  display_name = "GKE Workload Service Account"
  description  = "Service account for GKE pod workloads with minimal permissions"
}
