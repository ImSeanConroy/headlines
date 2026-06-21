provider "aws" {
  default_tags {
    tags = {
      Project     = var.project_name
      Environment = "terraform"
      ManagedBy   = var.environment
    }
  }
}

provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}

provider "aws" {
  region = "eu-central-1"
  alias  = "frankfurt"
}