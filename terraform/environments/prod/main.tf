module "vpc" {
  source = "../../modules/vpc"

  project_name         = var.project_name
  environment          = local.environment
  vpc_cidr             = var.vpc_cidr
  availability_zones   = var.availability_zones
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  nat_per_az           = var.nat_per_az
  tags                 = local.common_tags
}

module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = local.environment
  vpc_id       = module.vpc.vpc_id
  tags         = local.common_tags
}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = local.environment
  tags         = local.common_tags
}

module "alb" {
  source = "../../modules/alb"

  project_name         = var.project_name
  environment          = local.environment
  vpc_id               = module.vpc.vpc_id
  public_subnet_ids    = module.vpc.public_subnet_ids
  alb_sg_id            = module.security.alb_sg_id
  origin_verify_header = var.origin_verify_header
  tags                 = local.common_tags
}

module "asg" {
  source = "../../modules/asg"

  project_name            = var.project_name
  environment             = local.environment
  ami_id                  = var.ami_id
  private_subnet_ids      = module.vpc.private_subnet_ids
  app_sg_id               = module.security.app_sg_id
  instance_profile_name   = module.iam.instance_profile_name
  target_group_arn        = module.alb.target_group_arn
  target_group_arn_suffix = module.alb.target_group_arn_suffix
  alb_arn_suffix          = module.alb.alb_arn_suffix
  tags                    = local.common_tags
  cloudwatch_agent_config = module.monitoring.agent_config

  depends_on = [module.alb]
}

module "edge" {
  source = "../../modules/edge"

  project_name         = var.project_name
  environment          = local.environment
  alb_dns_name         = module.alb.alb_dns_name
  origin_verify_header = var.origin_verify_header
  enable_waf           = var.enable_waf
  tags                 = local.common_tags
}

module "monitoring" {
  source = "../../modules/monitoring"

  project_name            = var.project_name
  environment             = local.environment
  alb_arn_suffix          = module.alb.alb_arn_suffix
  target_group_arn_suffix = module.alb.target_group_arn_suffix
  minimum_healthy_hosts   = 2
  log_retention_days      = 7
  tags                    = local.common_tags
}