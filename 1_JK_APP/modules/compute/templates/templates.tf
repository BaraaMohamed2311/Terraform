resource "aws_launch_template" "App_Template_tf" {
  name = "App_Template_tf"
  image_id = var.ami_id
  instance_type = var.instance_type
  monitoring {
    enabled = true
  }

  network_interfaces {
    associate_public_ip_address = true 
    subnet_id = var.main_public_subnet_id
    security_groups = ["${var.App_sg_tf}"] 
  }

  placement {
    availability_zone = var.az
  }


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "AppTemplate_tf"
    }
  }

  user_data = filebase64("${path.module}/appTempUD.sh")
}
#####################################################################

resource "aws_launch_template" "Bastion_Template_tf" {
  name = "Bastion_Template_tf"

  image_id = var.ami_id


  instance_type = var.instance_type

  network_interfaces {
    associate_public_ip_address = true # we need to access this directly to access any other ec2
    subnet_id = var.main_public_subnet_id 
     security_groups = ["${var.Bastion_sg_tf}"]
  }

  placement {
    availability_zone = var.az
  }


  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "BastionTemplate_tf"
    }
  }

  user_data = filebase64("${path.module}/jenkinsUD.sh")
}


#####################################################


output "App_Template_tf" {
    description = "ID of the main VPC "
    value = aws_launch_template.App_Template_tf.id
}

output "Bastion_Template_tf" {
    description = "ID of the main VPC's public subnet "
    value = aws_launch_template.Bastion_Template_tf.id
}

