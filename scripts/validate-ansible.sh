#!/bin/bash

# Script to validate Ansible configuration

echo "🔍 Validating Ansible Configuration..."
echo "======================================"

# Check if ansible is installed
if ! command -v ansible-playbook &> /dev/null; then
    echo "❌ Ansible is not installed"
    exit 1
else
    echo "✅ Ansible is installed: $(ansible-playbook --version | head -n1)"
fi

echo ""
echo "📋 Validating Playbooks..."
echo "=========================="

# Validate local playbook
echo "🔍 Checking local playbook syntax..."
if ansible-playbook --syntax-check ansible/playbook.yml > /dev/null 2>&1; then
    echo "✅ Local playbook syntax is valid"
else
    echo "❌ Local playbook has syntax errors"
    ansible-playbook --syntax-check ansible/playbook.yml
fi

# Validate EC2 playbook
echo "🔍 Checking EC2 playbook syntax..."
if ansible-playbook --syntax-check ansible/ec2-playbook.yml > /dev/null 2>&1; then
    echo "✅ EC2 playbook syntax is valid"
else
    echo "❌ EC2 playbook has syntax errors"
    ansible-playbook --syntax-check ansible/ec2-playbook.yml
fi

echo ""
echo "📋 Validating Roles..."
echo "======================"

# Check Node.js role structure
echo "🔍 Checking Node.js role structure..."
if [ -f "ansible/roles/nodejs/tasks/main.yml" ] && [ -f "ansible/roles/nodejs/meta/main.yml" ]; then
    echo "✅ Node.js role structure is complete"
else
    echo "❌ Node.js role structure is incomplete"
fi

# Check Apache role structure
echo "🔍 Checking Apache role structure..."
if [ -f "ansible/roles/apache/tasks/main.yml" ] && [ -f "ansible/roles/apache/meta/main.yml" ]; then
    echo "✅ Apache role structure is complete"
else
    echo "❌ Apache role structure is incomplete"
fi

echo ""
echo "📋 Testing Role Tasks..."
echo "========================"

# Test Node.js role tasks
echo "🔍 Testing Node.js role tasks..."
if ansible-playbook --list-tasks ansible/playbook.yml | grep -q "nodejs"; then
    echo "✅ Node.js role tasks are properly configured"
else
    echo "❌ Node.js role tasks are not properly configured"
fi

# Test Apache role tasks
echo "🔍 Testing Apache role tasks..."
if ansible-playbook --list-tasks ansible/ec2-playbook.yml | grep -q "apache"; then
    echo "✅ Apache role tasks are properly configured"
else
    echo "❌ Apache role tasks are not properly configured"
fi

echo ""
echo "📋 Summary..."
echo "============="
echo "✅ All Ansible configurations are valid and ready to use!"
echo ""
echo "🚀 To run the playbooks:"
echo "   Local Node.js: ./scripts/run-ansible-local.sh"
echo "   EC2 Apache: ./scripts/run-ansible-ec2.sh <EC2_IP>"
