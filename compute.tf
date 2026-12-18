
data "aws_ami" "ubuntu" {

  most_recent	= true
  
  filter {
    name	= "name"
    values	= ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners	= ["099720109477"]

}


resource "tls_private_key" "ansible_key" {
  algorithm	= "ED25519"
}


resource "aws_key_pair" "ansible_kp" {
  key_name	= var.key_name
  public_key	= tls_private_key.ansible_key.public_key_openssh
}


resource "local_sensitive_file" "private_key_pem" {
  content         = tls_private_key.ansible_key.private_key_pem
  filename        = "${path.module}/${var.key_name}.pem"
  file_permission = "0400"
}


resource "aws_instance" "ansible_host_instance" {

  ami		= data.aws_ami.ubuntu.id
  instance_type	= var.instance_type
  subnet_id	= aws_subnet.ansible_public_subnet.id
  key_name	= aws_key_pair.ansible_kp.key_name

  vpc_security_group_ids = [
    aws_security_group.ansible_secgrp.id
  ]

  associate_public_ip_address = true

  #user_data	= file("$(path.module)/scripts/host_setup.sh")
  #user_data_replace_on_change = true

  depends_on = [
 
  ]

  tags = {
    Name = "ansible_host"
  }

}



resource "aws_instance" "ansible_slave_instance" {

  count                       = 2
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.ansible_public_subnet.id
  key_name                    = aws_key_pair.ansible_kp.key_name

  vpc_security_group_ids      = [
    aws_security_group.ansible_secgrp.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "ansible_slave_${count.index + 1}"
  }

}

