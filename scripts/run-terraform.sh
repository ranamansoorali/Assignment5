#!/bin/bash

# Script to run Terraform commands

echo "Initializing Terraform..."
terraform init

echo "Planning Terraform deployment..."
terraform plan

echo "Applying Terraform configuration..."
terraform apply -auto-approve

echo "Terraform deployment completed!"
echo "EC2 instance details:"
terraform output
