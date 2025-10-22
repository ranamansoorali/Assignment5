# Assignment 5 - Complete Execution Guide

## 🎯 Assignment Requirements Completed

### ✅ 1. Install Node.js using Ansible roles on local system
- **Location**: `ansible/roles/nodejs/`
- **Command**: `./scripts/run-ansible-local.sh`
- **Features**: 
  - Uses NodeSource repository for latest Node.js 18.x
  - Includes verification steps
  - Proper error handling

### ✅ 2. Multi-stage Docker approach
- **Dockerfile**: Multi-stage build with Node.js (build) + Nginx (production)
- **React App**: Complete sample React application
- **Configuration**: Custom nginx.conf for React SPA routing

### ✅ 3. Create React application Docker image
- **Build Command**: `docker build -t assignment5-react-app .`
- **Run Command**: `docker run -p 80:80 assignment5-react-app`
- **Access**: http://localhost:80

### ✅ 4. Push Docker image to Docker Hub
- **Script**: `./scripts/build-and-push-docker.sh`
- **Note**: Update Docker Hub username in script before running

### ✅ 5. Create EC2 using Terraform
- **Location**: `terraform/main.tf`
- **Instance Type**: t2.micro (minimal)
- **Features**: VPC, Security Groups, Key Pair management
- **Command**: `./scripts/run-terraform.sh`

### ✅ 6. Install Apache using Ansible
- **Location**: `ansible/roles/apache/`
- **Features**: Apache installation, configuration, and port change

### ✅ 7. Change Apache port to 81 using Ansible role
- **Implementation**: Automated port configuration in Apache role
- **Verification**: Port 81 accessibility check

### ✅ 8. Multi-stage Docker Benefits (Answered)
- **Document**: `MULTI_STAGE_DOCKER_ANSWER.md`
- **Key Points**: Size reduction, security, performance, separation of concerns

## 🚀 Quick Start Commands

### 1. Install Node.js Locally
```bash
./scripts/run-ansible-local.sh
```

### 2. Build and Push Docker Image
```bash
# Update Docker Hub username first
nano scripts/build-and-push-docker.sh

# Build and push
./scripts/build-and-push-docker.sh
```

### 3. Create EC2 Instance
```bash
cd terraform
./scripts/run-terraform.sh
```

### 4. Configure Apache on EC2
```bash
# Get EC2 IP from Terraform output, then:
./scripts/run-ansible-ec2.sh <EC2_PUBLIC_IP>
```

### 5. Test Local Docker Container
```bash
docker build -t assignment5-react-app .
docker run -p 80:80 assignment5-react-app
# Access: http://localhost:80
```

## 📁 Project Structure

```
assignment5/
├── ansible/
│   ├── roles/
│   │   ├── nodejs/          # Node.js installation role
│   │   └── apache/          # Apache configuration role
│   ├── playbook.yml        # Local Node.js playbook
│   └── ec2-playbook.yml    # EC2 Apache playbook
├── react-app/              # Sample React application
├── terraform/              # EC2 infrastructure
├── scripts/                # Automation scripts
├── Dockerfile              # Multi-stage Docker build
├── nginx.conf              # Nginx configuration
├── README.md               # Project documentation
└── MULTI_STAGE_DOCKER_ANSWER.md  # Multi-stage benefits
```

## 🔧 Prerequisites

- Ubuntu/Linux system
- Docker installed
- Terraform installed
- AWS CLI configured
- SSH key pair generated
- Ansible installed

## 🎯 Key Features Implemented

1. **Ansible Automation**: Complete infrastructure automation
2. **Multi-stage Docker**: Optimized container builds
3. **Terraform Infrastructure**: Infrastructure as Code
4. **React Application**: Modern web application
5. **Security**: Proper security group configurations
6. **Documentation**: Comprehensive guides and explanations

## 🚨 Important Notes

1. **Docker Hub**: Update username in build script
2. **AWS Credentials**: Ensure proper AWS configuration
3. **SSH Keys**: Generate and configure SSH key pairs
4. **Security Groups**: Ports 22, 80, 81 are open
5. **Cleanup**: Use `terraform destroy` to clean up resources

## 🎉 Assignment Complete!

All requirements have been implemented with proper documentation, automation scripts, and best practices. The project demonstrates a complete DevOps workflow using modern tools and practices.
