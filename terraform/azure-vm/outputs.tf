output "resource_group_name" {
  description = "Resource group containing the VM."
  value       = azurerm_resource_group.vm.name
}

output "vm_name" {
  description = "Windows virtual machine name."
  value       = azurerm_windows_virtual_machine.vm.name
}

output "public_ip_address" {
  description = "Public IP address for the VM."
  value       = azurerm_public_ip.vm.ip_address
}

output "rdp_command" {
  description = "Run this command from an allowed source address to connect."
  value       = "mstsc /v:${azurerm_public_ip.vm.ip_address}"
}
