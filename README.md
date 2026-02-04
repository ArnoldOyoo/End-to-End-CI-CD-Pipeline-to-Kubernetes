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

## Quick Start

1. Create an AWS account and an EKS cluster (or let Terraform provision it).
2. Create a GitHub repo and add this code.
3. Set GitHub Actions secrets:
   - `AWS_REGION`
   - `AWS_ACCOUNT_ID`
   - `ECR_REPOSITORY`
   - `EKS_CLUSTER_NAME`
   - `TF_STATE_BUCKET` (S3 bucket for Terraform state)
   - `TF_STATE_DYNAMODB_TABLE` (DynamoDB table for state locking)
4. Enable GitHub Actions with OIDC to AWS (see `infra/terraform/iam-oidc.md`).
5. Push to `main`.

## Notes

- The Terraform is safe by default: it creates ECR and includes optional EKS module stubs you can enable.
- The pipeline updates the Kubernetes deployment image using the commit SHA tag.

## Next Steps

- Replace the sample app in `app/` with your real app.
- Customize `k8s/deployment.yaml` resources and probes.
- Add more Prometheus alert rules in `monitoring/alerts.yaml`.

## Monitoring

The file `monitoring/alerts.yaml` contains a `PrometheusRule` resource compatible with kube-prometheus-stack.
Apply it into the `monitoring` namespace once Prometheus Operator is installed.
