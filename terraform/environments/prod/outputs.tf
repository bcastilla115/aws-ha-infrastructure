output "vpc_id" {
  description = "Production VPC identifier"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Production public subnet identifiers"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Production private subnet identifiers"
  value       = module.vpc.private_subnet_ids
}

output "nat_gateway_ids" {
  description = "Production NAT Gateway identifiers"
  value       = module.vpc.nat_gateway_ids
}

output "availability_zones" {
  description = "Production availability zones"
  value       = module.vpc.availability_zones
}

output "alb_sg_id" {
  description = "ALB security group identifier"
  value       = module.security.alb_sg_id
}

output "app_sg_id" {
  description = "Application security group identifier"
  value       = module.security.app_sg_id
}

output "instance_profile_name" {
  description = "Application instance profile name"
  value       = module.iam.instance_profile_name
}

output "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  value       = module.alb.alb_dns_name
}

output "target_group_arn" {
  description = "Application target group ARN"
  value       = module.alb.target_group_arn
}

output "asg_name" {
  description = "Auto Scaling Group name"
  value       = module.asg.asg_name
}

output "launch_template_id" {
  description = "Launch Template identifier"
  value       = module.asg.launch_template_id
}

output "launch_template_version" {
  description = "Launch Template version"
  value       = module.asg.launch_template_version
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution identifier"
  value       = module.edge.distribution_id
}

output "cloudfront_url" {
  description = "Public HTTPS application URL"
  value       = "https://${module.edge.distribution_domain_name}"
}

output "waf_arn" {
  description = "AWS WAF Web ACL ARN"
  value       = module.edge.waf_arn
}

output "nginx_access_log_group" {
  description = "Nginx access log group"
  value       = module.monitoring.access_log_group_name
}

output "nginx_error_log_group" {
  description = "Nginx error log group"
  value       = module.monitoring.error_log_group_name
}

output "monitoring_alarm_names" {
  description = "CloudWatch monitoring alarms"
  value       = module.monitoring.alarm_names
}