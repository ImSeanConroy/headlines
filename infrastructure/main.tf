data "aws_caller_identity" "current" {}

data "aws_region" "current" {}

# === S3 Bucket Configuration for Frontend ===

resource "aws_s3_bucket" "frontend" {
  bucket = "${local.name_prefix}-frontend"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  versioning_configuration {
    status = "Disabled"
  }
}

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

data "aws_iam_policy_document" "frontend_policy" {
  statement {
    effect = "Allow"
    actions = [
      "s3:GetObject"
    ]
    resources = [
     "${aws_s3_bucket.frontend.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.frontend.arn]
    }
  }
}

resource "aws_s3_bucket_policy" "frontend" {
  bucket   = "${local.name_prefix}-frontend"
  policy = data.aws_iam_policy_document.frontend_policy.json
}

# === AWS Certificate Manager Configuration ===

resource "aws_acm_certificate" "site" {
  provider          = aws.use1
  domain_name       = "headlines.${var.domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate" "reports" {
  provider          = aws.frankfurt
  domain_name       = "reports.${var.domain}"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }
}

# === CloudFront Origin Access Control ===

resource "aws_cloudfront_origin_access_control" "frontend" {
  name                              = "${local.name_prefix}-frontend-oac"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# === CloudFront Distribution ===

resource "aws_cloudfront_distribution" "frontend" {
  enabled             = true
  default_root_object = "index.html"
  comment             = "${local.name_prefix} frontend distribution"

  aliases = ["headlines.imseanconroy.co.uk"]

  origin {
    domain_name              = aws_s3_bucket.frontend.bucket_regional_domain_name
    origin_id                = "s3-${aws_s3_bucket.frontend.id}"
    origin_access_control_id = aws_cloudfront_origin_access_control.frontend.id
  }

  default_cache_behavior {
    target_origin_id       = "s3-${aws_s3_bucket.frontend.id}"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }

    min_ttl     = 0
    default_ttl = 3600
    max_ttl     = 86400
  }

  custom_error_response {
    error_code            = 403
    response_code         = 200
    response_page_path    = "/index.html"
    error_caching_min_ttl = 0
  }

  custom_error_response {
    error_code            = 404
    response_code         = 200
    response_page_path    = "/index.html"
    error_caching_min_ttl = 0
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate.site.arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
}

# === GitHub Actions OIDC Configuration ===

data "aws_iam_openid_connect_provider" "github" {
  arn = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/token.actions.githubusercontent.com"
}

data "aws_iam_policy_document" "github_s3_deploy" {
  statement {
    effect = "Allow"
    actions = [
      "s3:PutObject",
      "s3:DeleteObject",
      "s3:ListBucket"
    ]
    resources = [
      aws_s3_bucket.frontend.arn,
      "${aws_s3_bucket.frontend.arn}/*"
    ]
  }
}

resource "aws_iam_policy" "github_actions" {
  name   = "${local.name_prefix}-github-action-policy"
  policy = data.aws_iam_policy_document.github_s3_deploy.json
}


data "aws_iam_policy_document" "github_actions" {
  statement {
    effect = "Allow"
    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]
    principals {
      type        = "Federated"
      identifiers = [data.aws_iam_openid_connect_provider.github.arn]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values = ["repo:${var.github_user}/${var.github_repo}:ref:refs/heads/main"]
    }
  }
}

resource "aws_iam_role" "github_actions" {
  name   = "${local.name_prefix}-github-actions-role"
  assume_role_policy = data.aws_iam_policy_document.github_actions.json
}

resource "aws_iam_role_policy_attachment" "github_actions_attachment" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.github_actions.arn
}

# === S3 Configuration for API Service ===

resource "aws_s3_bucket" "artifacts" {
  bucket = "${local.name_prefix}-artifacts"
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id

  versioning_configuration {
    status = "Disabled"
  }
}

resource "aws_s3_object" "api_service_zip" {
  bucket = aws_s3_bucket.artifacts.id
  key    = "api-service"
  source = "./lambda/api-service/function.zip"
}

resource "aws_s3_object" "update_service_zip" {
  bucket = aws_s3_bucket.artifacts.id
  key    = "update-service"
  source = "./lambda/update-service/function.zip"
}

resource "aws_s3_object" "api_payload" {
  bucket = aws_s3_bucket.artifacts.id
  key    = "payload.json"
  source = "./lambda/payload.json"
}

# === Cloud Watch Configuration ===

resource "aws_cloudwatch_log_group" "api_service" {
  name = "/aws/lambda/${local.name_prefix}-api-service"
}

resource "aws_cloudwatch_log_group" "update_service" {
  name = "/aws/lambda/${local.name_prefix}-update-service"
}

# === API Service Lambda Configuration ===

data "aws_iam_policy_document" "api_service_policy" {
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = [
      "arn:aws:logs:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:log-group:${aws_cloudwatch_log_group.api_service.name}/*:*"
    ]
  }
  statement {
    effect = "Allow"
    actions = [
      "s3:GetObject"
    ]
    resources = [
      "${aws_s3_bucket.artifacts.arn}/*"
    ]
  }
}

resource "aws_iam_policy" "api_service" {
  name   = "${local.name_prefix}-api-service-policy"
  policy = data.aws_iam_policy_document.api_service_policy.json
}

data "aws_iam_policy_document" "api_service_role" {
  statement {
    effect = "Allow"
    actions = [
      "sts:AssumeRole"
    ]
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "api_service" {
  name   = "${local.name_prefix}-api-service-role"
  assume_role_policy = data.aws_iam_policy_document.api_service_role.json
}

resource "aws_iam_role_policy_attachment" "api_service_attachment" {
  role       = aws_iam_role.api_service.name
  policy_arn = aws_iam_policy.api_service.arn
}

resource "aws_lambda_function" "api_service" {
  function_name = "${local.name_prefix}-api-service"
  handler       = "index.handler"
  runtime       = "nodejs24.x"
  role          = aws_iam_role.api_service.arn
  s3_bucket     = aws_s3_bucket.artifacts.id
  s3_key        = aws_s3_object.api_service_zip.key

  environment {
    variables = {
      BUCKET_NAME = aws_s3_bucket.artifacts.id
      FILE_KEY    = aws_s3_object.api_payload.key
    }
  }
}

# === Gateway Configuration ===

resource "aws_apigatewayv2_api" "api_service" {
  name          = "${local.name_prefix}-api-service"
  protocol_type = "HTTP"

  cors_configuration {
    allow_origins = ["*"]
    allow_methods = ["GET"]
    allow_headers = ["content-type"]
    max_age       = 300
  }
}

resource "aws_apigatewayv2_integration" "api_service" {
  api_id                 = aws_apigatewayv2_api.api_service.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.api_service.arn
  integration_method     = "GET"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_route" "headlines" {
  api_id    = aws_apigatewayv2_api.api_service.id
  route_key = "GET /headlines"
  target    = "integrations/${aws_apigatewayv2_integration.api_service.id}"
}

resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.api_service.id
  name        = "$default"
  auto_deploy = true
}

resource "aws_lambda_permission" "api_service" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.api_service.arn
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.api_service.execution_arn}/*/*"
}

resource "aws_apigatewayv2_domain_name" "api_service" {
  domain_name = "reports.${var.domain}"

  domain_name_configuration {
    certificate_arn = aws_acm_certificate.reports.arn
    endpoint_type   = "REGIONAL"
    security_policy = "TLS_1_2"
  }
}

resource "aws_apigatewayv2_api_mapping" "reports" {
  api_id      = aws_apigatewayv2_api.api_service.id
  domain_name = aws_apigatewayv2_domain_name.api_service.id
  stage       = aws_apigatewayv2_stage.default.name
}

# === Update Service Lambda Configuration ===

data "aws_iam_policy_document" "update_service_policy" {
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = [
      "arn:aws:logs:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:log-group:${aws_cloudwatch_log_group.update_service.name}/*:*"
    ]
  }
  statement {
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]
    resources = [
      "${aws_s3_bucket.artifacts.arn}/*"
    ]
  }
}

resource "aws_iam_policy" "update_service" {
  name   = "${local.name_prefix}-update-service-policy"
  policy = data.aws_iam_policy_document.update_service_policy.json
}

data "aws_iam_policy_document" "update_service_role" {
  statement {
    effect = "Allow"
    actions = [
      "sts:AssumeRole"
    ]
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "update_service" {
  name   = "${local.name_prefix}-update-service-role"
  assume_role_policy = data.aws_iam_policy_document.update_service_role.json
}

resource "aws_iam_role_policy_attachment" "update_service_attachment" {
  role       = aws_iam_role.update_service.name
  policy_arn = aws_iam_policy.update_service.arn
}

resource "aws_lambda_function" "update_service" {
  function_name = "${local.name_prefix}-update-service"
  handler       = "index.handler"
  runtime       = "nodejs24.x"
  role          = aws_iam_role.update_service.arn
  s3_bucket     = aws_s3_bucket.artifacts.id
  s3_key        = aws_s3_object.update_service_zip.key
  timeout       = 45

  environment {
    variables = {
      BUCKET_NAME = aws_s3_bucket.artifacts.id
      FILE_KEY    = aws_s3_object.api_payload.key
      GEMINI_API_KEY = var.gemini_api_key
    }
  }
}

resource "aws_lambda_function_event_invoke_config" "update_service" {
  function_name          = aws_lambda_function.update_service.function_name
  maximum_retry_attempts = 2
  maximum_event_age_in_seconds = 3600
}

# === Event Bridge Configuration ===

resource "aws_cloudwatch_event_rule" "update_service" {
  name                = "${local.name_prefix}-update-service"
  schedule_expression = "cron(0 7 * * ? *)"
}

resource "aws_cloudwatch_event_target" "update_service" {
  rule      = aws_cloudwatch_event_rule.update_service.name
  target_id = "update-service"
  arn       = aws_lambda_function.update_service.arn
}

resource "aws_lambda_permission" "update_service" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.update_service.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.update_service.arn
}