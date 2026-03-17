# Create the Virtual Network
resource "azurerm_virtual_network" "vnet" {
  name                = "${var.env_name}-vnet"
  address_space       = [var.address_space]
  location            = var.location
  resource_group_name = var.rg_name
}

# Create a Subnet within the VNET
resource "azurerm_subnet" "subnet" {
  name                 = "${var.env_name}-subnet"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = [cidrsubnet(var.address_space, 8, 1)] 
}

# Additional Resource: Storage Account (Blob)
resource "azurerm_storage_account" "sa" {
  name                     = "${lower(var.env_name)}storage${random_string.suffix.result}"
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Random string to ensure Storage Account name is globally unique
resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}