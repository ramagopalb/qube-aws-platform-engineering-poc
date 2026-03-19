# Qube AWS Platform Engineering POC

**POC Project** for the Qube Research & Technologies `Cloud Engineer - AWS Specialist` role. It demonstrates AWS-focused platform engineering, secure infrastructure automation, internal tooling, and observability patterns for technically demanding research environments.

## Overview

This project shows a platform engineering stack with:

- **Terraform-driven cloud automation** for repeatable AWS infrastructure delivery
- **Kubernetes deployment patterns** for containerized service operations
- **Python and Go internal tooling** for provisioning and deployment workflows
- **Security guardrails** covering IAM, secrets management, and network controls
- **Observability configuration** using Prometheus and Grafana-style monitoring patterns
- **CI/CD automation** for safe change management on shared platform systems

## Why It Fits Qube

Qube's role centers on AWS platform engineering for research and technical users, with focus on scalable cloud design, resilience, automation, and secure operations. This POC mirrors that by combining:

- AWS-oriented infrastructure building blocks,
- internal enablement tooling for platform users,
- secure-by-default controls,
- reliability and observability workflows for high-performance environments.

## Architecture

```text
GitHub Actions
    |
    v
Platform CLI (Go/Python)
    |
    v
Terraform AWS Modules
    |
    +--> Kubernetes workloads
    +--> IAM and secrets controls
    +--> Network and firewall rules
    |
    v
Prometheus + Grafana Monitoring
```

## Project Structure

```text
qube-aws-platform-engineering-poc/
|-- terraform/
|   |-- main.tf
|   `-- variables.tf
|-- kubernetes/
|   |-- deployments/
|   `-- monitoring/
|-- platform-cli/
|   |-- provision.go
|   `-- deploy.py
|-- security/
|   |-- iam-policies.tf
|   |-- secrets-config.tf
|   `-- vpc-firewall.tf
|-- tests/
|   |-- test_kubernetes.py
|   |-- test_observability.py
|   |-- test_security.py
|   `-- test_terraform.py
|-- requirements.txt
`-- README.md
```

## Capabilities Demonstrated

- **AWS platform reliability:** reusable infra patterns, deployment safety, and service health checks
- **Cloud security:** IAM controls, secrets management, and network isolation
- **Internal tooling:** CLI-driven provisioning and deployment helpers for technical teams
- **Observability:** monitoring configuration and validation for shared platform services
- **Developer enablement:** automation that reduces manual toil and improves consistency

## Quick Start

```bash
python -m pip install -r requirements.txt
$env:PYTEST_DISABLE_PLUGIN_AUTOLOAD='1'
python -m pytest -q
```

## Technologies

- AWS-oriented Terraform
- Kubernetes
- Python
- Go
- GitHub Actions
- Prometheus
- Grafana

## Author

**Ram Gopal Reddy Basireddy**  
Cloud / Platform Engineer | AWS/GCP | Terraform, Python, Kubernetes  
[GitHub](https://github.com/ramagopalb) | [LinkedIn](https://www.linkedin.com/in/ram-ba-29b110261/)
