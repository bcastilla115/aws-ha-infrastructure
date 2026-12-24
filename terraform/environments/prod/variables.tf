variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "aws-ha-infrastructure"
}

variable "vpc_cidr" {
  description = "Production VPC CIDR block"
  type        = string
}

variable "availability_zones" {
  description = "Availability zones"
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
}

variable "nat_per_az" {
  description = "Deploy one NAT Gateway per AZ"
  type        = bool
  default     = true
}

variable "ami_id" {
  description = "Golden AMI identifier built by Packer"
  type        = string
}

variable "origin_verify_header" {
  description = "Secret header for CloudFront origin verification"
  type        = string
  sensitive   = true
}

variable "enable_waf" {
  description = "Enable AWS WAF protection"
  type        = bool
  default     = true
}