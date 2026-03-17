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

# Additional Resource: Storage Account
resource "azurerm_storage_account" "sa" {
  # Storage names must be 3-24 chars, lowercase alphanumeric only
  name                     = "${lower(var.env_name)}storage${random_string.suffix.result}"
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# Random string for unique storage naming
resource "random_string" "suffix" {
  length  = 4
  special = false
  upper   = false
}

# 1. Create a Container inside the Storage Account
resource "azurerm_storage_container" "container" {
  name                  = "data-container"
  storage_account_name  = azurerm_storage_account.sa.name # Use name for better compatibility
  container_access_type = "private"
}

# 2. Create the Blob (The actual file)
resource "azurerm_storage_blob" "example_blob" {
  name                   = "hello-world.txt"
  storage_account_name   = azurerm_storage_account.sa.name
  storage_container_name = azurerm_storage_container.container.name
  type                   = "Block"
  
  # CORRECTED: Use 'content' instead of 'source_content' for modern providers
  source_content                = "Hello from the ${var.env_name} environment!"
}
