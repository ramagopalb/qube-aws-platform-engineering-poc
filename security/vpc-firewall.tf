# VPC firewall rules for network security
# Demonstrates cloud security controls

resource "google_compute_firewall" "allow_internal" {
  name    = "allow-internal"
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = ["10.0.0.0/8"]
  description   = "Allow all internal traffic within VPC"
}

resource "google_compute_firewall" "deny_external_ssh" {
  name    = "deny-external-ssh"
  network = var.network_name

  deny {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  priority      = 1000
  description   = "Deny external SSH access (security hardening)"
}
