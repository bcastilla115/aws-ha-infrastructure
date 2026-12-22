output "asg_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.web.name
}

output "asg_arn" {
  description = "Auto Scaling Group ARN"
  value       = aws_autoscaling_group.web.arn
}

output "launch_template_id" {
  description = "Launch Template identifier"
  value       = aws_launch_template.web.id
}

output "launch_template_version" {
  description = "Latest Launch Template version"
  value       = aws_launch_template.web.latest_version
}

output "scaling_policy_arn" {
  description = "Target Tracking scaling policy ARN"
  value       = aws_autoscaling_policy.request_tracking.arn
}