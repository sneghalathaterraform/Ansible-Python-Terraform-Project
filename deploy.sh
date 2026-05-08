#!/bin/bash
set -e

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Step 1: Terraform Init & Apply"
cd "$PROJECT_DIR/terraform-config"
terraform init -input=false
terraform apply -auto-approve

echo "==> Step 2: Generate Ansible Inventory"
cd "$PROJECT_DIR"
python3 scripts/generate_inventory.py

echo "==> Step 3: Run Ansible Playbook"
cd "$PROJECT_DIR/ansible"
ansible-playbook -i inventory/hosts.ini playbook.yml

echo "==> Deployment complete!"
