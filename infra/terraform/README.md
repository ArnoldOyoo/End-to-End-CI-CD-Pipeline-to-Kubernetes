# Terraform

This Terraform config creates an ECR repository and optionally provisions EKS using an existing VPC.

## Usage

```bash
terraform init \
  -backend-config="bucket=$TF_STATE_BUCKET" \
  -backend-config="dynamodb_table=$TF_STATE_DYNAMODB_TABLE" \
  -backend-config="key=infra/terraform.tfstate" \
  -backend-config="region=$AWS_REGION"

terraform plan \
  -var="aws_region=$AWS_REGION" \
  -var="ecr_repository_name=$ECR_REPOSITORY"
```

## EKS (Optional)

Set these variables to enable EKS provisioning:

- `enable_eks = true`
- `eks_cluster_name`
- `vpc_id`
- `private_subnet_ids`

You can also bring your own EKS cluster and skip Terraform EKS entirely.
