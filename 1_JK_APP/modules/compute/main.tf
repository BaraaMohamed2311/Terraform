resource "aws_instance" "App_t2m_tf" {
  
  key_name = "${module.keyPairs_mod.others_key.id}"

  # Reference the launch template
  launch_template {
    id      = module.Template_mod.App_Template_tf
    version = "$Latest"
  }
  tags = {
    Name = "App_t2m_tf"
  }
}

resource "aws_instance" "devAccess_t2m_tf" {
  key_name = "${module.keyPairs_mod.devAccess_key.id}"
  # Reference the launch template
  launch_template {
    id      = module.Template_mod.Bastion_Template_tf
    version = "$Latest"
  }
  tags = {
    Name = "devAccess_t2m_tf"
  }
}




module "keyPairs_mod" {
  source = "./key-pairs"
}

module "Template_mod" {
  source = "./templates"
  az = var.az
  cidr_block = var.cidr_block
  ami_id = var.ami_id
  instance_type = var.instance_type
  main_public_subnet_id = var.main_public_subnet_id 
  Bastion_sg_tf = var.Bastion_sg_tf
  App_sg_tf = var.App_sg_tf
  
}

