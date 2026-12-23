variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "ami_id" {
  description = "Golden AMI identifier"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "private_subnet_ids" {
  description = "Private subnet identifiers"
  type        = list(string)
}

variable "app_sg_id" {
  description = "Application security group identifier"
  type        = string
}

variable "instance_profile_name" {
  description = "EC2 IAM instance profile name"
  type        = string
}

variable "target_group_arn" {
  description = "ALB target group ARN"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target group ARN suffix"
  type        = string
}

variable "alb_arn_suffix" {
  description = "Application Load Balancer ARN suffix"
  type        = string
}

variable "min_size" {
  description = "Minimum number of instances"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Initial desired number of instances"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of instances"
  type        = number
  default     = 4
}

variable "instance_warmup" {
  description = "Instance warmup and health check grace period"
  type        = number
  default     = 180
}

variable "request_count_target" {
  description = "Target requests per instance per minute"
  type        = number
  default     = 600
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}

variable "cloudwatch_agent_config" {
  description = "CloudWatch Agent configuration"
  type        = string
  default     = null
}