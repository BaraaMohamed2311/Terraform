
variable "region" {
  description = "The name of the the bucket created by this module"
  type        = string
  
}

variable "bucket_name" {
  description = "The name of the the bucket created by this module"
  type        = string
  
}

variable "aws_sns_topic_arn" {
  description = "The arn of the sns topic created by this module"
  type        = string
  
}
