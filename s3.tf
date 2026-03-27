# -------------------------------------------------------
# S3 Bucket – trained AI model storage
# -------------------------------------------------------

resource "aws_s3_bucket" "model_store" {
  bucket = "${var.project_name}-models-${var.environment}"
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "model_store" {
  bucket = aws_s3_bucket.model_store.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Server-side encryption (AES-256 / SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "model_store" {
  bucket = aws_s3_bucket.model_store.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

# Versioning – keeps previous model versions
resource "aws_s3_bucket_versioning" "model_store" {
  bucket = aws_s3_bucket.model_store.id

  versioning_configuration {
    status = var.model_bucket_versioning ? "Enabled" : "Suspended"
  }
}

# Lifecycle rule – expire old non-current versions
resource "aws_s3_bucket_lifecycle_configuration" "model_store" {
  count  = var.model_expiration_days > 0 ? 1 : 0
  bucket = aws_s3_bucket.model_store.id

  rule {
    id     = "expire-old-model-versions"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = var.model_expiration_days
    }
  }
}
