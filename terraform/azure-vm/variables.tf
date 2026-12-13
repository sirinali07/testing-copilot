variable "location" {
  description = "Azure region for the resources."
  type        = string
  default     = "eastus"
}

variable "name_prefix" {
  description = "Lowercase prefix used in Azure resource names."
  type        = string
  default     = "demo-win2025"

  validation {
    condition     = can(regex("^[a-z0-9-]{1,20}$", var.name_prefix))
    error_message = "name_prefix must be 1-20 lowercase letters, numbers, or hyphens."
  }
}

variable "vm_size" {
  description = "Azure VM size. Confirm availability and pricing in the selected region."
  type        = string
  default     = "Standard_B2s"
}

variable "computer_name" {
  description = "Windows computer name (maximum 15 characters)."
  type        = string
  default     = "winserver2025"

  validation {
    condition     = length(var.computer_name) <= 15
    error_message = "computer_name must be 15 characters or fewer."
  }
}

variable "administrator_username" {
  description = "Local Windows administrator username."
  type        = string
  default     = "azureadmin"
}

variable "administrator_password" {
  description = "Local Windows administrator password. Supply interactively or via TF_VAR_administrator_password."
  type        = string
  sensitive   = true

  validation {
    condition = (
      length(var.administrator_password) >= 12 &&
      can(regex("[A-Z]", var.administrator_password)) &&
      can(regex("[a-z]", var.administrator_password)) &&
      can(regex("[0-9]", var.administrator_password)) &&
      can(regex("[^A-Za-z0-9]", var.administrator_password))
    )
    error_message = "administrator_password must be at least 12 characters and include uppercase, lowercase, numeric, and special characters."
  }
}

variable "admin_cidr" {
  description = "Required IPv4 CIDR allowed to connect to RDP, for example your-public-ip/32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && var.admin_cidr != "0.0.0.0/0"
    error_message = "admin_cidr must be a valid IPv4 CIDR range and cannot allow RDP from the entire internet."
  }
}

variable "virtual_network_cidr" {
  description = "Address range for the virtual network."
  type        = string
  default     = "10.20.0.0/16"
}

variable "subnet_cidr" {
  description = "Address range for the VM subnet."
  type        = string
  default     = "10.20.1.0/24"
}

variable "tags" {
  description = "Tags applied to Azure resources."
  type        = map(string)
  default = {
    managed_by = "terraform"
  }
}
