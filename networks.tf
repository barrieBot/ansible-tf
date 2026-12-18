
resource "aws_vpc" "ansible_vpc" {
  cidr_block		= var.vpc_cidr
  enable_dns_support	= true
  enable_dns_hostnames	= true

  tags = {
    "Name" = "ansible_vpc"
  }

}


data "aws_availability_zones" "available" {
  state = "available"
}



resource "aws_subnet" "ansible_public_subnet" {
  vpc_id                  = aws_vpc.ansible_vpc.id
  cidr_block              = var.subnet_cidr
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    "Name" = "ansible_public_subnet"
  }
}




resource "aws_internet_gateway" "ansible_igw" {
  vpc_id = aws_vpc.ansible_vpc.id
  
  tags = {
    "Name" = "ansible_igw"
  }

}


resource "aws_route_table" "ansible_rtb" {
  vpc_id = aws_vpc.ansible_vpc.id

  route {
    cidr_block	= "0.0.0.0/0"
    gateway_id	= aws_internet_gateway.ansible_igw.id
  }

  tags = {
    "Name" = "ansible_rtb"
  }

}

resource "aws_route_table_association" "ansible_rta" {
  subnet_id		= aws_subnet.ansible_public_subnet.id
  route_table_id	= aws_route_table.ansible_rtb.id
}
