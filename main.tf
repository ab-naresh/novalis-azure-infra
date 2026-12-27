# 1. Resource Group
resource "azurerm_resource_group" "novalis_rg" {
  name     = var.rg_name
  location = var.location
}

# 2. Virtual Network
resource "azurerm_virtual_network" "novalis_vnet" {
  name                = var.vnet_name
  location            = azurerm_resource_group.novalis_rg.location
  resource_group_name = azurerm_resource_group.novalis_rg.name
  address_space       = ["10.0.0.0/16"]
}

# 3. Three Subnets
resource "azurerm_subnet" "novalis_subnet_1" {
  name                 = "novalis-subnet-1" # Used for AKS Nodes
  resource_group_name  = azurerm_resource_group.novalis_rg.name
  virtual_network_name = azurerm_virtual_network.novalis_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_subnet" "novalis_subnet_2" {
  name                 = "novalis-subnet-2" # Reserved for Ingress / App Gateway
  resource_group_name  = azurerm_resource_group.novalis_rg.name
  virtual_network_name = azurerm_virtual_network.novalis_vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_subnet" "novalis_subnet_3" {
  name                 = "novalis-subnet-3" # Reserved for Backend / Services
  resource_group_name  = azurerm_resource_group.novalis_rg.name
  virtual_network_name = azurerm_virtual_network.novalis_vnet.name
  address_prefixes     = ["10.0.3.0/24"]
}

# 4. Network Security Group (NSG)
resource "azurerm_network_security_group" "novalis_nsg" {
  name                = var.nsg_name
  location            = azurerm_resource_group.novalis_rg.location
  resource_group_name = azurerm_resource_group.novalis_rg.name

  security_rule {
    name                       = "Allow-HTTP-HTTPS"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_ranges    = ["80", "443"]
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# Associate NSG with all 3 Subnets
resource "azurerm_subnet_network_security_group_association" "nsg_assoc_1" {
  subnet_id                 = azurerm_subnet.novalis_subnet_1.id
  network_security_group_id = azurerm_network_security_group.novalis_nsg.id
}

resource "azurerm_subnet_network_security_group_association" "nsg_assoc_2" {
  subnet_id                 = azurerm_subnet.novalis_subnet_2.id
  network_security_group_id = azurerm_network_security_group.novalis_nsg.id
}

resource "azurerm_subnet_network_security_group_association" "nsg_assoc_3" {
  subnet_id                 = azurerm_subnet.novalis_subnet_3.id
  network_security_group_id = azurerm_network_security_group.novalis_nsg.id
}

# 5. Azure Container Registry (ACR)
resource "azurerm_container_registry" "novalis_acr" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.novalis_rg.name
  location            = azurerm_resource_group.novalis_rg.location
  sku                 = "Basic"
  admin_enabled       = false
}

# 6. Azure Kubernetes Service (AKS - Free Tier Control Plane)
resource "azurerm_kubernetes_cluster" "novalisaks99" {
  name                = var.aks_name
  location            = azurerm_resource_group.novalis_rg.location
  resource_group_name = azurerm_resource_group.novalis_rg.name
  dns_prefix          = "novalisaks99"
  sku_tier            = "Free"

 default_node_pool {
  name           = "systempool"
  vm_size        = var.node_vm_size
  node_count     = var.node_count
  max_pods       = var.max_pods
  os_disk_size_gb = var.os_disk_size_gb
}

  node_provisioning_profile {
    mode = "Manual"
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
    service_cidr   = "10.1.0.0/16"
    dns_service_ip = "10.1.0.10"
  }
}


# 7. Grant AKS Permission to Pull Images from ACR
resource "azurerm_role_assignment" "novalis_aks_acr_pull" {
  principal_id                     = azurerm_kubernetes_cluster.novalisaks99.kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.novalis_acr.id
  skip_service_principal_aad_check = true
}
