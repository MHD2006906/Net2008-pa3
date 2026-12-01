#!/bin/bash

#!/bin/bash

cd "$(dirname "$0")"

if [ "$1" = "destroy" ]; then
    echo "Destroying PA3 infrastructure..."
    cd infra
    terraform destroy -auto-approve
    cd ..
    echo "PA3 cleanup completed!"
    exit 0
fi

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
