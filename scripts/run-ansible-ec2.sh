#!/bin/bash

# Script to run Ansible playbook on EC2 instance
# Usage: ./run-ansible-ec2.sh <EC2_PUBLIC_IP>

if [ $# -eq 0 ]; then
    echo "Usage: $0 <EC2_PUBLIC_IP>"
    echo "Example: $0 54.123.45.67"
    exit 1
fi

EC2_IP=$1

echo "Running Ansible playbook on EC2 instance at $EC2_IP..."

# Create inventory file
cat > inventory.ini << EOF
[ec2_instances]
$EC2_IP ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/id_rsa ansible_ssh_common_args='-o StrictHostKeyChecking=no'
EOF

# Run the playbook
ansible-playbook -i inventory.ini ansible/ec2-playbook.yml

echo "Ansible playbook completed!"
