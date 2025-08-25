#!/bin/bash

# Step into terraform directory and apply configuration
cd ../terraform
terraform init
terraform apply -auto-approve

# Capture the public IP of the provisioned instance
IP=$(terraform output -raw instance_ip)

# Run ansible playbook on the provisioned instance (update SSH key path)
ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i "$IP," -u ec2-user --private-key ~/.ssh/your-key.pem ../ansible/playbook.yml

