terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Create VPC
resource "aws_vpc" "assignment5_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "assignment5-vpc"
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "assignment5_igw" {
  vpc_id = aws_vpc.assignment5_vpc.id

  tags = {
    Name = "assignment5-igw"
  }
}

# Create Subnet
resource "aws_subnet" "assignment5_subnet" {
  vpc_id                  = aws_vpc.assignment5_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "assignment5-subnet"
  }
}

# Create Route Table
resource "aws_route_table" "assignment5_rt" {
  vpc_id = aws_vpc.assignment5_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.assignment5_igw.id
  }

  tags = {
    Name = "assignment5-rt"
  }
}

# Associate Route Table with Subnet
resource "aws_route_table_association" "assignment5_rta" {
  subnet_id      = aws_subnet.assignment5_subnet.id
  route_table_id = aws_route_table.assignment5_rt.id
}

# Create Security Group
resource "aws_security_group" "assignment5_sg" {
  name_prefix = "assignment5-sg"
  vpc_id      = aws_vpc.assignment5_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 81
    to_port     = 81
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "assignment5-sg"
  }
}

# Create Key Pair
resource "aws_key_pair" "assignment5_key" {
  key_name   = "assignment5-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

# Create EC2 Instance
resource "aws_instance" "assignment5_instance" {
  ami                    = "ami-0c02fb55956c7d316"  # Ubuntu 20.04 LTS
  instance_type          = "t2.micro"              # Minimal instance type
  key_name               = aws_key_pair.assignment5_key.key_name
  vpc_security_group_ids = [aws_security_group.assignment5_sg.id]
  subnet_id              = aws_subnet.assignment5_subnet.id

  user_data = <<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y python3
              EOF

  tags = {
    Name = "assignment5-instance"
  }
}

# Output the public IP
output "instance_public_ip" {
  value = aws_instance.assignment5_instance.public_ip
}

output "instance_public_dns" {
  value = aws_instance.assignment5_instance.public_dns
}
