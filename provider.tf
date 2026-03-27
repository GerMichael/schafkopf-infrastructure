provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "schafkopf"
      ManagedBy   = "terraform"
      Environment = var.environment
    }
  }
}
