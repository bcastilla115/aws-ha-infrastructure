locals {
  name_prefix = "${var.project_name}-${var.environment}"

  log_prefix = "/ha/${var.environment}/nginx"

  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  })
}