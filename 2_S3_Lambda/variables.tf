
variable "region" {
  description = "AWS Deployment region.."
  type        = string 
  default = "us-east-1"
}

variable "az" {
  description = "AWS Deployment region.."
  type        = string 
  default = "us-east-1a"
}


variable "bucket_name" {
  description = "The name of the S3 bucket to be created"
  type        = string
  default     = "mybucket-tf"
  
}





