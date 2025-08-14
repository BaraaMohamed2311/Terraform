module "S3" {
  source = "./modules/S3"
  bucket_name = var.bucket_name
  Resizer_Lambda_name = module.Lambda.Resizer_Lambda_name
  Resizer_Lambda_arn  = module.Lambda.Resizer_Lambda_arn
  
}

module "Lambda" {
  source = "./modules/Lambda"
  bucket_name = var.bucket_name
  region = var.region  # Only defined once
  aws_sns_topic_arn = module.SNS.aws_sns_topic_arn
  
}

module "SNS" {
  source = "./modules/SNS"
}