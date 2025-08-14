# enable S3 trigger for Lambda function
resource "aws_lambda_permission" "allow_bucket_trigger" {
  statement_id  = "AllowExecutionFromS3Bucket"
  action        = "lambda:InvokeFunction"
  function_name = var.Resizer_Lambda_name
  principal     = "s3.amazonaws.com"
  source_arn    = aws_s3_bucket.mybucket_tf.arn
}

resource "aws_s3_bucket_notification" "bucket_notification" {
  bucket = aws_s3_bucket.mybucket_tf.id

  lambda_function {
    lambda_function_arn = var.Resizer_Lambda_arn
    events              = ["s3:ObjectCreated:*"]
    filter_prefix       = "images/"
  }

  depends_on = [aws_lambda_permission.allow_bucket_trigger]
}

# bucket creation
resource "random_id" "bucket_suffix" {
  byte_length = 4
}


# bucket creation
resource "aws_s3_bucket" "mybucket_tf" {
    bucket = "${var.bucket_name}-${random_id.bucket_suffix.hex}"
    force_destroy = true

  tags = {
    Name        = "${var.bucket_name}-${random_id.bucket_suffix.hex}"
    Environment = "Dev"
  }
}

output "mybucket_tf" {
    value = aws_s3_bucket.mybucket_tf.id
    description = "The ID of the S3 bucket created by this module"
}