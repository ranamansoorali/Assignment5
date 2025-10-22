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

# Get latest Ubuntu 20.04 LTS AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Generate random suffix for unique naming
resource "random_id" "suffix" {
  byte_length = 4
}

# Create VPC
resource "aws_vpc" "assignment5_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "assignment5-vpc-${random_id.suffix.hex}"
  }
}

# Create Internet Gateway
resource "aws_internet_gateway" "assignment5_igw" {
  vpc_id = aws_vpc.assignment5_vpc.id

  tags = {
    Name = "assignment5-igw-${random_id.suffix.hex}"
  }
}

# Create Subnet
resource "aws_subnet" "assignment5_subnet" {
  vpc_id                  = aws_vpc.assignment5_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "assignment5-subnet-${random_id.suffix.hex}"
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
    Name = "assignment5-rt-${random_id.suffix.hex}"
  }
}

# Associate Route Table with Subnet
resource "aws_route_table_association" "assignment5_rta" {
  subnet_id      = aws_subnet.assignment5_subnet.id
  route_table_id = aws_route_table.assignment5_rt.id
}

# Create Security Group
resource "aws_security_group" "assignment5_sg" {
  name        = "assignment5-sg-${random_id.suffix.hex}"
  description = "Security group for Assignment 5 - allows SSH, HTTP, and custom port 81"
  vpc_id      = aws_vpc.assignment5_vpc.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Custom Apache Port"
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
    Name = "assignment5-sg-${random_id.suffix.hex}"
  }
}

# Create Key Pair
resource "aws_key_pair" "assignment5_key" {
  key_name   = "assignment5-key-${random_id.suffix.hex}"
  public_key = file("~/.ssh/id_rsa.pub")
  
  lifecycle {
    create_before_destroy = true
  }
}

# Create EC2 Instance
resource "aws_instance" "assignment5_instance" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  key_name               = aws_key_pair.assignment5_key.key_name
  vpc_security_group_ids = [aws_security_group.assignment5_sg.id]
  subnet_id              = aws_subnet.assignment5_subnet.id

  user_data = <<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y python3 python3-pip
              apt-get install -y ansible
              
              # Create a simple test page
              echo "<h1>Assignment 5 - EC2 Instance Ready</h1>" > /var/www/html/index.html
              
              # Log the setup
              echo "Assignment 5 EC2 instance setup completed at $(date)" >> /var/log/assignment5-setup.log
              EOF

  tags = {
    Name = "assignment5-instance-${random_id.suffix.hex}"
  }
}

# Output the public IP
output "instance_public_ip" {
  value       = aws_instance.assignment5_instance.public_ip
  description = "Public IP address of the EC2 instance"
}

output "instance_public_dns" {
  value       = aws_instance.assignment5_instance.public_dns
  description = "Public DNS name of the EC2 instance"
}

output "instance_id" {
  value       = aws_instance.assignment5_instance.id
  description = "ID of the EC2 instance"
}

output "vpc_id" {
  value       = aws_vpc.assignment5_vpc.id
  description = "ID of the VPC"
}

output "security_group_id" {
  value       = aws_security_group.assignment5_sg.id
  description = "ID of the security group"
}
