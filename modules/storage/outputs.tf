output "storage_account_name" {
  value = azurerm_storage_account.cold_storage.name
}

output "storage_account_key" {
  value = azurerm_storage_account.cold_storage.primary_access_key
}

output "container_name" {
  value = azurerm_storage_container.archived.name
}
