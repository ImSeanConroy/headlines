variable "environment" {
  type        = string
  description = "Environment name for tagging resources"
}

variable "project_name" {
  type        = string
  description = "Project name for tagging resources"
}

variable "organisation_name" {
  type        = string
  description = "Organization name for tagging resources"
}

variable "github_user" {
  type        = string
  description = "GitHub username or organization"
}

variable "github_repo" {
  type        = string
  description = "GitHub repository name"
}

variable "gemini_api_key" {
  type        = string
  description = "Gemini api key"
  sensitive   = true
}

variable "domain" {
  type        = string
  description = "Domain name for the application"
}