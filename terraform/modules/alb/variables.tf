variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "VPC identifier"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet identifiers for the ALB"
  type        = list(string)
}

variable "alb_sg_id" {
  description = "Application Load Balancer security group ID"
  type        = string
}

variable "origin_verify_header" {
  description = "Secret header used to verify CloudFront origin requests"
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[a-fA-F0-9]{64}$", var.origin_verify_header))
    error_message = "The origin verification header must contain 64 hexadecimal characters."
  }
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}