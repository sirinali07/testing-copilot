# Azure Windows Server 2025 VM

This Terraform configuration creates a Windows Server 2025 Azure VM, its resource group, virtual network, subnet, network interface, static public IP, and network security group. RDP (TCP 3389) is allowed only from the required `admin_cidr`; do not change this to `0.0.0.0/0`.

The VM has a public IP and incurs Azure charges while resources exist. Choose a VM size and region supported by your subscription and review the plan before applying.

## Prerequisites

- Terraform 1.5 or later
- Azure CLI and an Azure subscription with permission to create the listed resources
- Windows Server 2025 Marketplace image availability in the selected region

## Deploy from PowerShell

```powershell
az login
$env:ARM_SUBSCRIPTION_ID = "<your-subscription-id>"
terraform -chdir=terraform\azure-vm init
terraform -chdir=terraform\azure-vm plan -var="admin_cidr=<your-public-ip>/32"
terraform -chdir=terraform\azure-vm apply -var="admin_cidr=<your-public-ip>/32"
```

Terraform prompts for the sensitive administrator password. Use a password of at least 12 characters containing uppercase and lowercase letters, a number, and a special character. Avoid passing it on the command line or committing it to a `.tfvars` file.

After apply, use the `rdp_command` output to connect. RDP connections are accepted only from the CIDR supplied for `admin_cidr`.

## Clean up

To delete the VM and its supporting resources:

```powershell
terraform -chdir=terraform\azure-vm destroy -var="admin_cidr=<your-public-ip>/32"
```

Terraform state contains the administrator password in plain text, even though Terraform marks the input as sensitive. Keep state out of source control and use an encrypted remote backend with restricted access for team or production use.
