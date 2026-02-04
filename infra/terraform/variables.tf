variable "aws_region" {
  type        = string
  description = "AWS region to deploy into"
}

variable "ecr_repository_name" {
  type        = string
  description = "ECR repository name"
}

variable "enable_eks" {
  type        = bool
  description = "Enable EKS provisioning (advanced)."
  default     = false
}

variable "eks_cluster_name" {
  type        = string
  description = "EKS cluster name (when enable_eks = true)"
  default     = ""
}

variable "eks_version" {
  type        = string
  description = "EKS version (when enable_eks = true)"
  default     = "1.29"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID for EKS (when enable_eks = true)"
  default     = ""
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for EKS (when enable_eks = true)"
  default     = []
}
