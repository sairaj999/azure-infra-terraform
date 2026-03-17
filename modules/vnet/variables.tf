variable "env_name" {
  description = "The name of the environment (e.g., dev, prod)"
  type        = string
}

variable "address_space" {
  description = "The address space for the VNET"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "rg_name" {
  description = "Name of the existing Resource Group"
  type        = string
}