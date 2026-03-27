output "model_bucket_name" {
  description = "Name of the S3 bucket for trained models"
  value       = aws_s3_bucket.model_store.id
}

output "model_bucket_arn" {
  description = "ARN of the S3 bucket for trained models"
  value       = aws_s3_bucket.model_store.arn
}

output "model_readwrite_policy_arn" {
  description = "ARN of the IAM policy granting read/write access to the model bucket"
  value       = aws_iam_policy.model_readwrite.arn
}

output "model_readonly_policy_arn" {
  description = "ARN of the IAM policy granting read-only access to the model bucket"
  value       = aws_iam_policy.model_readonly.arn
}
