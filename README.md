# Assignment 5 - DevOps Automation

This project demonstrates the complete DevOps automation workflow using Ansible, Docker, and Terraform.

## Project Structure

```
assignment5/
├── ansible/
│   ├── roles/
│   │   ├── nodejs/          # Ansible role for Node.js installation
│   │   └── apache/          # Ansible role for Apache configuration
│   ├── playbook.yml        # Local Node.js installation
│   └── ec2-playbook.yml    # EC2 Apache configuration
├── react-app/              # Sample React application
├── terraform/              # Terraform configuration for EC2
├── scripts/                # Helper scripts
├── Dockerfile              # Multi-stage Docker build
├── nginx.conf              # Nginx configuration
└── README.md
```

## Prerequisites

- Ubuntu/Linux system
- Docker installed
- Terraform installed
- AWS CLI configured
- SSH key pair generated

## Step-by-Step Execution

### 1. Install Node.js using Ansible

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run Ansible playbook to install Node.js locally
./scripts/run-ansible-local.sh
```

### 2. Build and Push Docker Image

```bash
# Update Docker Hub username in the script
nano scripts/build-and-push-docker.sh

# Build and push Docker image
./scripts/build-and-push-docker.sh
```

### 3. Create EC2 Instance with Terraform

```bash
cd terraform
./scripts/run-terraform.sh
```

### 4. Configure Apache on EC2

```bash
# Get the EC2 public IP from Terraform output
# Then run Ansible playbook on EC2
./scripts/run-ansible-ec2.sh <EC2_PUBLIC_IP>
```

## Multi-Stage Docker Build

The Dockerfile uses a multi-stage build approach:

1. **Build Stage (Node.js)**: Compiles the React application
2. **Production Stage (Nginx)**: Serves the built application

### Benefits of Multi-Stage Docker Build:

1. **Smaller Final Image**: Only includes production dependencies
2. **Security**: Build tools and source code are not in production image
3. **Performance**: Faster deployment and reduced attack surface
4. **Separation of Concerns**: Build and runtime environments are isolated

## Accessing the Application

- **Local React App**: http://localhost:3000 (development)
- **Docker Container**: http://localhost:80 (production)
- **EC2 Apache**: http://<EC2_IP>:81

## Cleanup

```bash
# Destroy Terraform resources
cd terraform
terraform destroy -auto-approve

# Remove Docker image
docker rmi <image_name>
```

## Troubleshooting

1. **Ansible Issues**: Ensure Python3 is installed on target systems
2. **Docker Issues**: Check Docker daemon is running
3. **Terraform Issues**: Verify AWS credentials and region
4. **EC2 Connection**: Ensure security groups allow SSH (port 22)
