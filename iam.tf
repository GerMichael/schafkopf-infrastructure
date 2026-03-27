# -------------------------------------------------------
# IAM Policy – read/write access to the model bucket
# -------------------------------------------------------

data "aws_iam_policy_document" "model_readwrite" {
  statement {
    sid    = "AllowModelBucketReadWrite"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject",
      "s3:ListBucket",
      "s3:GetBucketLocation",
    ]
    resources = [
      aws_s3_bucket.model_store.arn,
      "${aws_s3_bucket.model_store.arn}/*",
    ]
  }
}

resource "aws_iam_policy" "model_readwrite" {
  name   = "${var.project_name}-model-readwrite-${var.environment}"
  policy = data.aws_iam_policy_document.model_readwrite.json
}

# -------------------------------------------------------
# IAM Policy – read-only access (for inference / serving)
# -------------------------------------------------------

data "aws_iam_policy_document" "model_readonly" {
  statement {
    sid    = "AllowModelBucketReadOnly"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:ListBucket",
      "s3:GetBucketLocation",
    ]
    resources = [
      aws_s3_bucket.model_store.arn,
      "${aws_s3_bucket.model_store.arn}/*",
    ]
  }
}

resource "aws_iam_policy" "model_readonly" {
  name   = "${var.project_name}-model-readonly-${var.environment}"
  policy = data.aws_iam_policy_document.model_readonly.json
}
