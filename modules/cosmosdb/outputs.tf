output "connection_string" {
  value = azurerm_cosmosdb_account.account.connection_strings[0]
}
