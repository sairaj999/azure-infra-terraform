output "vnet_id" {
  description = "The ID of the created Virtual Network"
  value       = azurerm_virtual_network.vnet.id
}

output "storage_account_name" {
  description = "The name of the created Storage Account"
  value       = azurerm_storage_account.sa.name
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}