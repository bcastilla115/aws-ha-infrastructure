output "distribution_id" {
  description = "CloudFront distribution identifier"
  value       = aws_cloudfront_distribution.main.id
}

output "distribution_domain_name" {
  description = "CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.main.domain_name
}

output "waf_arn" {
  description = "AWS WAF Web ACL ARN"
  value       = var.enable_waf ? aws_wafv2_web_acl.edge[0].arn : null
}