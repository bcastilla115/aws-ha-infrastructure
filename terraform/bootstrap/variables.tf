variable "aws_region" {
  description = "AWS region for infrastructure deployment"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name for resource identification"
  type        = string
  default     = "aws-ha-infrastructure"
}

variable "github_repository" {
  description = "GitHub repository in owner/name format"
  type        = string
}

variable "enable_github_oidc" {
  description = "Enable GitHub Actions access to AWS IAM roles"
  type        = bool
  default     = false
}

variable "github_oidc_repository" {
  description = "GitHub repository identity for OIDC authentication"
  type        = string
}