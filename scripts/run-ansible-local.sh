#!/bin/bash

# Script to run Ansible playbook for local Node.js installation

echo "Running Ansible playbook to install Node.js locally..."

# Check if ansible is installed
if ! command -v ansible-playbook &> /dev/null; then
    echo "Ansible is not installed. Installing Ansible..."
    sudo apt update
    sudo apt install -y ansible
fi

# Run the playbook
ansible-playbook -i localhost, -c local ansible/playbook.yml

echo "Node.js installation completed!"
