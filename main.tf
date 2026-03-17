# 1. Create a single Resource Group to hold everything
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
}

# 2. Deploy Development Environment using the module
module "dev_environment" {
  source        = "./modules/vnet"
  env_name      = "dev"
  address_space = "10.0.0.0/16"
  location      = azurerm_resource_group.main.location
  rg_name       = azurerm_resource_group.main.name
}

# 3. Deploy Production Environment using the module
module "prod_environment" {
  source        = "./modules/vnet"
  env_name      = "prod"
  address_space = "10.1.0.0/16"
  location      = azurerm_resource_group.main.location
  rg_name       = azurerm_resource_group.main.name
}