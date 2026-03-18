# Azure Multi-Environment VNET & Storage Module

This repository contains a **reusable Terraform module** designed to deploy foundational networking and storage infrastructure in Azure. It demonstrates how to use a single module to manage separate **Development** and **Production** environments.

## 🏗️ Architecture Overview
The project uses a modular structure to ensure consistency across environments:
- **Networking**: Creates a Virtual Network (VNET) and a dynamically calculated Subnet.
- **Storage**: Deploys a Storage Account with a unique random suffix.
- **Additional Resource**: Automatically creates a **Blob Container** and a **Hello-World Blob** within each environment.

## 📁 Project Structure
```text
.
├── modules/
│   └── vnet/            # The Reusable Module
│       ├── main.tf      # Logic for VNET, Subnet, Storage & Blob
│       ├── variables.tf # Module input definitions
│       └── outputs.tf   # Module output definitions
├── main.tf              # Environment orchestration (Dev & Prod)
├── providers.tf         # AzureRM Provider configuration
├── variables.tf         # Global project variables
└── README.md            # Documentation
