variable "aws_region" {
  description = "AWS region for the infrastructure"
  type        = string
  default     = "eu-central-1"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "Environment must be one of: dev, prod."
  }
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "schafkopf"
}

variable "model_bucket_versioning" {
  description = "Enable versioning on the model storage bucket"
  type        = bool
  default     = true
}

variable "model_expiration_days" {
  description = "Number of days after which non-current model versions are deleted (0 to disable)"
  type        = number
  default     = 0
}
