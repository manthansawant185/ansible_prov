resource "aws_vpc" "anible_vpc" {
  cidr_block           = "192.168.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "ansible_vpc"
  }

}

resource "aws_subnet" "anible_subnet" {
  vpc_id                  = aws_vpc.anible_vpc.id
  map_public_ip_on_launch = true
  cidr_block              = "192.168.0.64/26"
  availability_zone       = "ap-south-1a"

  tags = {
    Name = "ansible_public_subnet"
  }

}

resource "aws_internet_gateway" "ansible_igw" {
  vpc_id = aws_vpc.anible_vpc.id

  tags = {
    Name = "ansible_igw"
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.anible_vpc.id
  route {
    gateway_id = aws_internet_gateway.ansible_igw.id
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = "public_rt"
  }
}

resource "aws_route_table_association" "public_rt_asspc" {
  route_table_id = aws_route_table.public_rt.id
  subnet_id      = aws_subnet.anible_subnet.id
}

