# IAM ROLE and POLICY for Lambda function to access S3 bucket
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_resizer_role_tf" {
name   = "lambda_resizer_role_tf"
assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json

  tags = {
    Name        = "lambda_resizer_role_tf"
    Environment = "Dev"
  }
  description = "IAM role for Lambda function to access S3 bucket"
  path        = "/"
  force_detach_policies = true
}


resource "aws_iam_policy" "lambda_resizer_policy_tf" {
 name        = "lambda_resizer_tf"
  path        = "/"
  description = "Allows Lambda to access S3 for resizing images"


  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:DeleteObject",
          "s3:GetObject",
          "s3:PutObject",
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "sns:Publish"
        ]
        Effect   = "Allow"
        Resource = "*"
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "attach_iam_policy_to_iam_role" {
 role        = aws_iam_role.lambda_resizer_role_tf.name
 policy_arn  = aws_iam_policy.lambda_resizer_policy_tf.arn
}


# Convert code to Zip file
data "archive_file" "ZippedLambdaFunction" {
  type        = "zip"
  source_file = "${path.module}/script/service.js"
  output_path = "${path.module}/function.zip"
}

# Convert dependency layer to Zip file
data "archive_file" "ZippedDepsFunction" {
  type        = "zip"
  source_dir = "${path.module}/deps"
  output_path = "${path.module}/deps.zip"
}
resource "aws_lambda_layer_version" "resizer_layer_tf" {
  filename   = data.archive_file.ZippedDepsFunction.output_path
  layer_name = "resizer_layer_tf"
  compatible_runtimes = ["nodejs20.x"]
}


# Lambda function 

resource "aws_lambda_function" "Resizer_Lambda_tf" {
  filename         = data.archive_file.ZippedLambdaFunction.output_path
  function_name    = "lambda_resizer_function_tf"
  role             = aws_iam_role.lambda_resizer_role_tf.arn
  handler          = "service.handler"
  source_code_hash = data.archive_file.ZippedLambdaFunction.output_base64sha256

  runtime = "nodejs20.x"

  layers = [aws_lambda_layer_version.resizer_layer_tf.arn]

   environment {
    variables = {
        Region= var.region,
        BucketName= var.bucket_name,
        aws_sns_topic_arn= var.aws_sns_topic_arn
    }
  }
    tags = {
        Name        = "Resizer_Lambda_tf"
        Environment = "Dev"
    }

}

output "Resizer_Lambda_arn" {
  value = aws_lambda_function.Resizer_Lambda_tf.arn
  description = "The arn of the Lambda function created by this module"
}

output "Resizer_Lambda_name" {
  value = aws_lambda_function.Resizer_Lambda_tf.function_name
  description = "The name of the Lambda function created by this module"
}