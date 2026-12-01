#!/bin/bash

cd "$(dirname "$0")"

echo "Starting PA3..."


echo "Building Docker image..."
docker build -t net2008-pa3:1.0 ./app


echo "Running Terraform..."
cd infra
terraform init
terraform apply -auto-approve
cd ..


echo "Running Ansible..."
cd ansible
ansible-playbook -i inventory.ini site.yml
ansible-playbook -i inventory.ini site.yml
cd ..


echo "Checking reports..."
curl -f http://localhost:8800/summary.json
curl -f http://localhost:8800/summary.xml

echo "PA3 completed successfully!"
