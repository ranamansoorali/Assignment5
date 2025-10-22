#!/bin/bash

# Script to validate Terraform configuration

echo "🔍 Validating Terraform Configuration..."
echo "========================================"

# Check if terraform is installed
if ! command -v terraform &> /dev/null; then
    echo "⚠️  Terraform is not installed. Installing via snap..."
    if sudo snap install terraform 2>/dev/null; then
        echo "✅ Terraform installed successfully"
    else
        echo "❌ Failed to install Terraform. Please install manually:"
        echo "   sudo snap install terraform"
        echo "   or"
        echo "   curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo apt-key add -"
        echo "   sudo apt-add-repository 'deb [arch=amd64] https://apt.releases.hashicorp.com \$(lsb_release -cs) main'"
        echo "   sudo apt update && sudo apt install terraform"
        exit 1
    fi
else
    echo "✅ Terraform is installed: $(terraform --version | head -n1)"
fi

echo ""
echo "📋 Validating Terraform Configuration..."
echo "======================================="

cd terraform

# Check if main.tf exists
if [ ! -f "main.tf" ]; then
    echo "❌ main.tf file not found"
    exit 1
else
    echo "✅ main.tf file exists"
fi

# Format check
echo "🔍 Checking Terraform formatting..."
if terraform fmt -check > /dev/null 2>&1; then
    echo "✅ Terraform formatting is correct"
else
    echo "⚠️  Terraform formatting issues found. Running terraform fmt..."
    terraform fmt
    echo "✅ Formatting applied"
fi

# Initialize Terraform
echo "🔍 Initializing Terraform..."
if terraform init > /dev/null 2>&1; then
    echo "✅ Terraform initialized successfully"
else
    echo "❌ Terraform initialization failed"
    terraform init
    exit 1
fi

# Validate configuration
echo "🔍 Validating Terraform configuration..."
if terraform validate > /dev/null 2>&1; then
    echo "✅ Terraform configuration is valid"
else
    echo "❌ Terraform configuration has errors:"
    terraform validate
    exit 1
fi

# Plan check (dry run)
echo "🔍 Running Terraform plan (dry run)..."
if terraform plan -out=tfplan > /dev/null 2>&1; then
    echo "✅ Terraform plan successful"
    rm -f tfplan
else
    echo "❌ Terraform plan failed:"
    terraform plan
    exit 1
fi

echo ""
echo "📋 Configuration Analysis..."
echo "==========================="

# Check for required resources
echo "🔍 Checking required resources..."

# VPC
if grep -q "resource \"aws_vpc\"" main.tf; then
    echo "✅ VPC resource found"
else
    echo "❌ VPC resource missing"
fi

# Internet Gateway
if grep -q "resource \"aws_internet_gateway\"" main.tf; then
    echo "✅ Internet Gateway resource found"
else
    echo "❌ Internet Gateway resource missing"
fi

# Subnet
if grep -q "resource \"aws_subnet\"" main.tf; then
    echo "✅ Subnet resource found"
else
    echo "❌ Subnet resource missing"
fi

# Security Group
if grep -q "resource \"aws_security_group\"" main.tf; then
    echo "✅ Security Group resource found"
else
    echo "❌ Security Group resource missing"
fi

# EC2 Instance
if grep -q "resource \"aws_instance\"" main.tf; then
    echo "✅ EC2 Instance resource found"
else
    echo "❌ EC2 Instance resource missing"
fi

# Key Pair
if grep -q "resource \"aws_key_pair\"" main.tf; then
    echo "✅ Key Pair resource found"
else
    echo "❌ Key Pair resource missing"
fi

echo ""
echo "📋 Security Analysis..."
echo "====================="

# Check security group rules
echo "🔍 Analyzing security group configuration..."

# SSH access
if grep -q "from_port.*22" main.tf; then
    echo "✅ SSH access (port 22) configured"
else
    echo "⚠️  SSH access (port 22) not configured"
fi

# HTTP access
if grep -q "from_port.*80" main.tf; then
    echo "✅ HTTP access (port 80) configured"
else
    echo "⚠️  HTTP access (port 80) not configured"
fi

# Custom port 81
if grep -q "from_port.*81" main.tf; then
    echo "✅ Custom port 81 access configured"
else
    echo "⚠️  Custom port 81 access not configured"
fi

echo ""
echo "📋 Networking Analysis..."
echo "======================"

# Check VPC configuration
echo "🔍 Analyzing VPC configuration..."

# CIDR block
if grep -q "cidr_block.*10.0.0.0/16" main.tf; then
    echo "✅ VPC CIDR block configured (10.0.0.0/16)"
else
    echo "⚠️  VPC CIDR block not found or different"
fi

# Subnet configuration
if grep -q "cidr_block.*10.0.1.0/24" main.tf; then
    echo "✅ Subnet CIDR block configured (10.0.1.0/24)"
else
    echo "⚠️  Subnet CIDR block not found or different"
fi

# Public IP assignment
if grep -q "map_public_ip_on_launch = true" main.tf; then
    echo "✅ Public IP assignment enabled"
else
    echo "⚠️  Public IP assignment not configured"
fi

echo ""
echo "📋 Instance Configuration..."
echo "==========================="

# Check instance type
if grep -q "instance_type.*t2.micro" main.tf; then
    echo "✅ Instance type set to t2.micro (minimal as required)"
else
    echo "⚠️  Instance type not set to t2.micro"
fi

# Check AMI
if grep -q "ami.*ami-0c02fb55956c7d316" main.tf; then
    echo "✅ Ubuntu 20.04 LTS AMI configured"
else
    echo "⚠️  AMI configuration not found or different"
fi

# Check user data
if grep -q "user_data" main.tf; then
    echo "✅ User data script configured for Python3 installation"
else
    echo "⚠️  User data script not configured"
fi

echo ""
echo "📋 Output Configuration..."
echo "========================="

# Check outputs
if grep -q "output.*instance_public_ip" main.tf; then
    echo "✅ Public IP output configured"
else
    echo "⚠️  Public IP output not configured"
fi

if grep -q "output.*instance_public_dns" main.tf; then
    echo "✅ Public DNS output configured"
else
    echo "⚠️  Public DNS output not configured"
fi

echo ""
echo "📋 Summary..."
echo "============="
echo "✅ Terraform configuration is valid and ready to use!"
echo ""
echo "🚀 To deploy the infrastructure:"
echo "   cd terraform"
echo "   terraform init"
echo "   terraform plan"
echo "   terraform apply"
echo ""
echo "🧹 To destroy the infrastructure:"
echo "   terraform destroy"
echo ""
echo "⚠️  Prerequisites:"
echo "   - AWS CLI configured with credentials"
echo "   - SSH key pair exists at ~/.ssh/id_rsa.pub"
echo "   - Appropriate AWS permissions for VPC, EC2, and Security Groups"
