# Key Pair 1: devAccess
resource "tls_private_key" "devAccess_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "devAccess_pair" {
  key_name   = "devAccessKey"
  public_key = tls_private_key.devAccess_key.public_key_openssh 
}

resource "local_file" "devAccess_private_key" {  
  content  = tls_private_key.devAccess_key.private_key_pem
  filename = "devAccessKey.pem"
  file_permission = "0400" 
}

# Key Pair 2: others
resource "tls_private_key" "others_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "others_pair" {  
  key_name   = "othersKey"
  public_key = tls_private_key.others_key.public_key_openssh 
}

resource "local_file" "others_private_key" {  
  content  = tls_private_key.others_key.private_key_pem
  filename = "othersKey.pem"
  file_permission = "0400"
}

# Outputs
output "devAccess_key" {
  value = aws_key_pair.devAccess_pair  
  sensitive = true  # Mark as sensitive to hide private key
}

output "others_key" {
  value = aws_key_pair.others_pair  
  sensitive = true
}