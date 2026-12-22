output "vpc_id" {
  description = "VPC identifier"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = aws_vpc.main.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet identifiers"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "Private subnet identifiers"
  value       = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  description = "Internet Gateway identifier"
  value       = aws_internet_gateway.main.id
}

output "nat_gateway_ids" {
  description = "NAT Gateway identifiers"
  value       = aws_nat_gateway.main[*].id
}

output "availability_zones" {
  description = "Availability zones used by the VPC"
  value       = var.availability_zones
}

output "public_route_table_id" {
  description = "Public route table identifier"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "Private route table identifiers"
  value       = aws_route_table.private[*].id
}