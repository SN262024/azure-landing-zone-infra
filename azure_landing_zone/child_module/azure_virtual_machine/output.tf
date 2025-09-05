output "nic_id" {
  description = "The ID of the NIC for the VM"
  value       = azurerm_network_interface.nic.id
}
