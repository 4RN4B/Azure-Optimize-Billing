provider "azurerm" {
  features {}
}

module "cosmosdb" {
  source              = "./modules/cosmosdb"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "storage" {
  source              = "./modules/storage"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "function_app" {
  source                    = "./modules/function_app"
  resource_group_name       = var.resource_group_name
  location                  = var.location
  cosmosdb_connection       = module.cosmosdb.connection_string
  storage_account_name      = module.storage.storage_account_name
  storage_account_key       = module.storage.storage_account_key
  archive_container_name    = module.storage.container_name
}