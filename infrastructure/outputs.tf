output "AWS_S3_BUCKET" {
  value       = aws_s3_bucket.frontend.bucket
  description = "The name of the frontend S3 bucket"
}

output "AWS_ROLE_ARN" {
  value       = aws_iam_role.github_actions.arn
  description = "The ARN of the IAM role for GitHub Actions"
}

output "VITE_API_URL" {
  value       =  "${aws_apigatewayv2_stage.default.invoke_url}headlines"
  description = "The invoke URL for the API Gateway"
}

output "cloudfront_url" {
  value = "https://${aws_cloudfront_distribution.frontend.domain_name}"
}

output "cloudfront_distribution_id" {
  value = aws_cloudfront_distribution.frontend.id
}