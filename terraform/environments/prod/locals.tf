locals {
  environment = "prod"

  common_tags = {
    Project     = var.project_name
    Environment = local.environment
    Owner       = "Bryan-Toledo"
    ManagedBy   = "Terraform"
    CostCenter  = "Portfolio"
  }
}