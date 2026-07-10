output "AWS_S3_BUCKET" {
  value       = aws_s3_bucket.frontend.bucket
  description = "The name of the frontend S3 bucket"
}

output "AWS_ROLE_ARN" {
  value       = aws_iam_role.github_actions.arn
  description = "The ARN of the IAM role for GitHub Actions"
}

output "CLOUDFRONT_URL" {
  value       = "https://${aws_cloudfront_distribution.frontend.domain_name}"
  description = "The CloudFront distribution URL"
}

output "CLOUDFRONT_DISTRIBUTION_ID" {
  value       = aws_cloudfront_distribution.frontend.id
  description = "The CloudFront distribution ID"
}

output "HEADLINES_DNS_TARGET" {
  value       = aws_cloudfront_distribution.frontend.domain_name
  description = "CNAME target for headlines"
}

output "REPORTS_DNS_TARGET" {
  value       = aws_apigatewayv2_domain_name.api_service.domain_name_configuration[0].target_domain_name
  description = "CNAME target for reports"
}

output "HEADLINES_DOMAIN" {
  value       = "headlines.${var.domain}"
  description = "Custom domain for CloudFront frontend"
}

output "REPORTS_DOMAIN" {
  value       = "reports.${var.domain}"
  description = "Custom domain for API Gateway"
}