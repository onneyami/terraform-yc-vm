# Terraform Yandex Cloud VM Module

This project provides a reusable Terraform module for creating a virtual machine in Yandex Cloud with configurable resources, disk size, and SSH access. It includes a sample `dev` environment.

## Features

- Configurable VM name, resources (CPU, RAM, core fraction), disk size.
- Automatic public IP assignment (NAT).
- SSH key injection via metadata.
- Outputs: external IP, internal IP, VM ID.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) (>= 1.0)
- [Yandex Cloud account](https://cloud.yandex.com/) with a folder and a service account (or OAuth token)
- Existing network and subnet (can be created manually or via Terraform)

## Usage

### 1. Configure Yandex Cloud provider

Set up authentication via environment variable:

```bash
export YC_TOKEN=$(yc iam create-token)
# or use OAuth token: export YC_TOKEN="your-oauth-token"
```

Alternatively, create a service account and use key file.

### 2. Prepare environment variables

Create `terraform.tfvars` from the example:

```
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your folder ID and SSH public key.

### 3. Initialize and apply

```
terraform init
terraform plan
terraform apply
```

### 4. Access the VM

After apply, output will show the external IP. Connect via SSH:

```
ssh ubuntu@<external_ip>
```

### 5. Destroy resources

```
terraform destroy
```
