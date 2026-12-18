
resource "aws_security_group" "ansible_secgrp" {
  name		= "ansible_machines"
  description	= "Sec-Grp 4 EC2 instances set up using Ansible"

  vpc_id	= aws_vpc.ansible_vpc.id

  tags = {
    "Name" = "ansible-sec-group"
  }
}


resource "aws_vpc_security_group_ingress_rule" "sg_https_incoming" {
  security_group_id	= aws_security_group.ansible_secgrp.id
  cidr_ipv4		= "0.0.0.0/0"
  from_port		= 443
  to_port		= 443
  ip_protocol		= "tcp"

}


resource "aws_vpc_security_group_ingress_rule" "sg_http_incoming" {
  security_group_id     = aws_security_group.ansible_secgrp.id
  cidr_ipv4             = "0.0.0.0/0"
  from_port             = 80
  to_port               = 80
  ip_protocol           = "tcp"

}

resource "aws_vpc_security_group_ingress_rule" "sg_ssh_incoming" {
  security_group_id     = aws_security_group.ansible_secgrp.id
  cidr_ipv4             = "0.0.0.0/0"
  from_port             = 22
  to_port               = 22
  ip_protocol           = "tcp"

}



resource "aws_vpc_security_group_egress_rule" "sg_all_outgoing" {
  security_group_id     = aws_security_group.ansible_secgrp.id
  cidr_ipv4             = "0.0.0.0/0"
  ip_protocol		= "-1"

}
