output "frontend_url" {
  value       = aws_s3_bucket_website_configuration.frontend.website_endpoint
  description = "The website endpoint for the frontend S3 bucket"
}

output "AWS_S3_BUCKET" {
  value       = aws_s3_bucket.frontend.bucket
  description = "The name of the frontend S3 bucket"
}

output "AWS_ROLE_ARN" {
  value       = aws_iam_role.github_actions.arn
  description = "The ARN of the IAM role for GitHub Actions"
}

output "VITE_API_URL" {
  value       =  "${aws_apigatewayv2_stage.prod.invoke_url}/headlines"
  description = "The invoke URL for the API Gateway"
}