resource "azurerm_storage_account" "cold_storage" {
  name                     = "coldstorageacct"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  access_tier              = "Cool"
}

resource "azurerm_storage_container" "archived" {
  name                  = "archived-billing-records"
  storage_account_name  = azurerm_storage_account.cold_storage.name
  container_access_type = "private"
}
