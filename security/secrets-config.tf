# Secrets Manager configuration for sensitive data
# Demonstrates secrets management security controls

resource "google_secret_manager_secret" "database_password" {
  secret_id = "database-password"

  replication {
    automatic = true
  }

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Secret version with rotation policy
resource "google_secret_manager_secret_version" "database_password_v1" {
  secret = google_secret_manager_secret.database_password.id

  # In real implementation: reference actual secret data
  secret_data = "placeholder-secret-data"
}
