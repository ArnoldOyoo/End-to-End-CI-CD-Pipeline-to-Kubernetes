output "ecr_repository_url" {
  value       = aws_ecr_repository.app.repository_url
  description = "ECR repository URL"
}

output "eks_cluster_name" {
  value       = var.enable_eks ? module.eks[0].cluster_name : null
  description = "EKS cluster name"
}
