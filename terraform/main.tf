# GCP Platform Engineering - Root Terraform Configuration
# Self-service platform infrastructure on Google Cloud Platform

terraform {
  required_version = ">= 1.5.0"
  
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

# VPC Network with security rules
module "vpc_network" {
  source = "./modules/vpc-network"
  
  network_name = "${var.environment}-platform-vpc"
  region       = var.gcp_region
  
  # Cost allocation tags
  labels = {
    environment = var.environment
    managed_by  = "terraform"
    team        = "platform-engineering"
  }
}

# GKE Cluster with autoscaling
module "gke_cluster" {
  source = "./modules/gke-cluster"
  
  cluster_name = "${var.environment}-gke-cluster"
  region       = var.gcp_region
  network      = module.vpc_network.network_name
  subnetwork   = module.vpc_network.subnet_name
  
  # Autoscaling configuration
  min_node_count = var.gke_min_nodes
  max_node_count = var.gke_max_nodes
  
  # Cost allocation tags
  labels = {
    environment = var.environment
    managed_by  = "terraform"
    team        = "platform-engineering"
  }
}

# BigQuery dataset for analytics (nice-to-have from JD)
module "bigquery_dataset" {
  source = "./modules/bigquery-dataset"
  
  dataset_id  = "${var.environment}_platform_analytics"
  location    = var.gcp_region
  description = "Platform analytics and cost monitoring data"
  
  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

# Outputs for platform CLI and CI/CD
output "gke_cluster_endpoint" {
  description = "GKE cluster API endpoint"
  value       = module.gke_cluster.endpoint
  sensitive   = true
}

output "vpc_network_name" {
  description = "VPC network name"
  value       = module.vpc_network.network_name
}

output "bigquery_dataset_id" {
  description = "BigQuery dataset ID"
  value       = module.bigquery_dataset.dataset_id
}
