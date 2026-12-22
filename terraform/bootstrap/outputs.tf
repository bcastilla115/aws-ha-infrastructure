output "state_bucket_name" {
  description = "Name of the Terraform state bucket"
  value       = aws_s3_bucket.state.id
}

output "state_bucket_arn" {
  description = "ARN of the Terraform state bucket"
  value       = aws_s3_bucket.state.arn
}

output "aws_region" {
  description = "Region project"
  value       = var.aws_region
}

output "github_plan_role_arn" {
  description = "ARN of the GitHub Actions Terraform plan role"
  value       = aws_iam_role.github_plan.arn
}

output "github_apply_role_arn" {
  description = "ARN of the GitHub Actions Terraform apply role"
  value       = aws_iam_role.github_apply.arn
}

output "github_packer_role_arn" {
  description = "ARN of the GitHub Actions Packer role"
  value       = aws_iam_role.github_packer.arn
}