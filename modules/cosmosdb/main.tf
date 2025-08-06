resource "azurerm_cosmosdb_account" "account" {
  name                = "cosmosbillingacct"
  location            = var.location
  resource_group_name = var.resource_group_name
  offer_type          = "Standard"
  kind                = "GlobalDocumentDB"
  consistency_policy {
    consistency_level = "Session"
  }
  capabilities {
    name = "EnableServerless"
  }
  geo_location {
    location          = var.location
    failover_priority = 0
  }
}

resource "azurerm_cosmosdb_sql_database" "db" {
  name                = "billingdb"
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.account.name
}

resource "azurerm_cosmosdb_sql_container" "container" {
  name                = "billingrecords"
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.account.name
  database_name       = azurerm_cosmosdb_sql_database.db.name

  partition_key_paths    = ["/userId"]
  partition_key_version  = 2

  default_ttl = 7776000  # 90 days

  indexing_policy {
    indexing_mode = "consistent"
  }
}