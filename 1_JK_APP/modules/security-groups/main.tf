########### Bastion Security Group ###########

resource "aws_security_group" "Bastion_sg_tf" {
 name        = "Bastion_sg_tf"
 description = "Allow HTTP/SSH to web server"
 vpc_id      =  var.main_vpc_id # attached to main vpc
}

resource "aws_security_group_rule" "allow_http_Bastion" {
 type              = "ingress"
 description       = "HTTP ingress for all ranges"
 from_port         = 80
 to_port           = 80
 protocol          = "tcp"
 cidr_blocks       = ["0.0.0.0/0"] # allow http from anywhere for the bastion host
 security_group_id = aws_security_group.Bastion_sg_tf.id
}

resource "aws_security_group_rule" "allow_SSH_Bastion" {
 type              = "ingress"
 description       = "allow SSH only from current subnet"
 from_port         = 22
 to_port           = 22
 protocol          = "tcp"
 cidr_blocks       = ["0.0.0.0/0"] # allow SSH from anywhere for the bastion host
 security_group_id = aws_security_group.Bastion_sg_tf.id
}

resource "aws_security_group_rule" "allow_Jenkins_Bastion" {
 type              = "ingress"
 description       = "allow 8080 Traffic"
 from_port         = 8080
 to_port           = 8080
 protocol          = "tcp"
 cidr_blocks       = ["0.0.0.0/0"]
 security_group_id = aws_security_group.Bastion_sg_tf.id
}

# Egress rule (allow all outbound traffic)
resource "aws_security_group_rule" "allow_all_egress_Bastion" {
  type              = "egress"
  description       = "Allow all outbound traffic"
  from_port         = 0    # All ports
  to_port           = 0    # All ports
  protocol          = "-1" # All protocols 
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.Bastion_sg_tf.id
}
########### App Security Group ###########
resource "aws_security_group" "App_sg_tf" {
 name        = "App_sg_tf"
 description = "Allow HTTP/SSH to web server"
 vpc_id      =  var.main_vpc_id # attached to main vpc
}

resource "aws_security_group_rule" "allow_http_App" {
 type              = "ingress"
 description       = "HTTP ingress for all ranges"
 from_port         = 80
 to_port           = 80
 protocol          = "tcp"
 cidr_blocks       = ["0.0.0.0/0"]
 security_group_id = aws_security_group.App_sg_tf.id
}

resource "aws_security_group_rule" "allow_SSH_App" {
 type              = "ingress"
 description       = "allow SSH only from current subnet"
 from_port         = 22
 to_port           = 22
 protocol          = "tcp"
 cidr_blocks       = ["0.0.0.0/0"] 
 security_group_id = aws_security_group.App_sg_tf.id
}

# Egress rule (allow all outbound traffic)
resource "aws_security_group_rule" "allow_all_egress_App" {
  type              = "egress"
  description       = "Allow all outbound traffic"
  from_port         = 0    # All ports
  to_port           = 0    # All ports
  protocol          = "-1" # All protocols 
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.App_sg_tf.id
}



######################################################################

output "Bastion_sg_tf" {
    description = "ID App & Bastion Security Group"
    value = aws_security_group.Bastion_sg_tf.id
}

output "App_sg_tf" {
    description = "ID App & Bastion Security Group"
    value = aws_security_group.App_sg_tf.id
}
