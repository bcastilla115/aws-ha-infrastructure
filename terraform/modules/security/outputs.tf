output "alb_sg_id" {
  description = "ALB security group identifier"
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "Application security group identifier"
  value       = aws_security_group.app.id
}