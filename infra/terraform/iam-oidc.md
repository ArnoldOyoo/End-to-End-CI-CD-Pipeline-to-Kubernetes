# GitHub Actions OIDC to AWS

Create an IAM role that GitHub Actions can assume via OIDC.
Attach permissions for ECR, EKS (if used), and Terraform state (S3 + DynamoDB).

Minimum policies typically needed:
- ECR push/pull
- EKS describe (and kubectl auth if using aws-iam-authenticator)
- S3 and DynamoDB for Terraform state

Tip: Use AWS IAM identity provider for `token.actions.githubusercontent.com` and trust policy
scoped to your repo and branch.
