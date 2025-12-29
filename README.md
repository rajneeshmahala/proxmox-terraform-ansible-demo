# Proxmox + Terraform + Ansible Demo

## Overview
This demo project shows how to:
- Provision a VM on Proxmox using Terraform
- Use a standardized cloud-init template
- Configure the VM using Ansible
- Install Apache (httpd)
- Set hostname and environment variables

## Architecture
Terraform provisions the VM via Proxmox API.
Ansible connects over SSH to configure the VM.

## Prerequisites
- Proxmox with Ubuntu 22.04 cloud-init template
- Terraform installed
- Ansible installed
- Proxmox API token
- SSH key-based access

## Steps

### 1. Provision VM using Terraform
```bash
cd terraform
terraform init
terraform apply
```

### 2. Configure VM using Ansible
```bash
cd ansible
ansible-playbook -i inventory.ini site.yml
```

### 3. Verify
- Access Apache via browser
- Check hostname and environment variables


