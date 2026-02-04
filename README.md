# End-to-End CI/CD Pipeline to Kubernetes

This repo is a minimal, end-to-end CI/CD scaffold that:

- Builds a container image
- Pushes it to Amazon ECR
- Deploys to Kubernetes
- Provisions infra with Terraform
- Ships Prometheus alert rules

## Architecture Diagram

```mermaid
flowchart LR
  Dev[Developer] -->|Push to main| GH[GitHub Repo]

  subgraph CI/CD[GitHub Actions]
    TF[Terraform Plan/Apply]
    Build[Build Image]
    Push[Push to ECR]
    Deploy[Deploy to Kubernetes]
  end

  GH --> CI/CD
  TF --> AWS[(AWS)]
  Build --> Push
  Push --> ECR[(Amazon ECR)]
  Deploy --> EKS[(Kubernetes Cluster)]

  EKS --> App[App Pods]
  Prom[Prometheus] --> Alerts[Alert Rules]
  App --> Prom
```

## Structure

- `app/` sample container app
- `infra/terraform/` Terraform for AWS (ECR + optional EKS placeholders)
- `k8s/` Kubernetes manifests
- `monitoring/` Prometheus alert rules
- `.github/workflows/` CI/CD pipeline
