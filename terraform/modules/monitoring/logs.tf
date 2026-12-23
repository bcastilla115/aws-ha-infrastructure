resource "aws_cloudwatch_log_group" "nginx_access" {
  name              = "${local.log_prefix}/access"
  retention_in_days = var.log_retention_days

  tags = local.common_tags
}

resource "aws_cloudwatch_log_group" "nginx_error" {
  name              = "${local.log_prefix}/error"
  retention_in_days = var.log_retention_days

  tags = local.common_tags
}