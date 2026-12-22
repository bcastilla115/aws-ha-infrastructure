output "instance_profile_name" {
  description = "EC2 instance profile name"
  value       = aws_iam_instance_profile.app.name
}

output "app_role_arn" {
  description = "Application IAM role ARN"
  value       = data.aws_iam_role.app.arn
}