variable "project_name" {
  type        = string
  description = "Project name"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
}

variable "vpc_id" {
  type        = string
  description = "VPC identifier"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}