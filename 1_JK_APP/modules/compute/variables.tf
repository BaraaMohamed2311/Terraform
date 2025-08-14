variable "region" {
  description = "AWS Deployment region.."
  type        = string 

}

variable "az" {
  description = "AWS Deployment region.."
  type        = string 

}
###################################################
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string 
}

variable "instance_type" {
  description = "the EC2 instance type"
  type        = string 
}

###################################################
variable "cidr_block" {
  description = "the EC2 instance type"
  type        = string 
}


variable "main_public_subnet_id" {
  description = "vpc vpc_id from output"
  type        = string 
}

###################################################

variable "Bastion_sg_tf" {
  description = "Bastion SG"
  type        = string 
}


variable "App_sg_tf" {
  description = "App SG"
  type        = string 
}




