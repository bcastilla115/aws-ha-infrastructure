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