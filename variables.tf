variable "subscription_id" {
  type      = string
  sensitive = true
}

variable "tenant_id" {
  type      = string
  sensitive = true
}

variable "client_id" {
  type      = string
  sensitive = true
}

variable "client_secret" {
  type      = string
  sensitive = true
}

variable "location" {
  type    = string
  default = "Central India"
}

variable "rg_name" {
  type    = string
  default = "novalis-rg"
}

variable "vnet_name" {
  type    = string
  default = "novalis-vnet"
}

variable "nsg_name" {
  type    = string
  default = "novalis-nsg"
}

variable "acr_name" {
  type    = string
  default = "novalisacr99"
}

variable "aks_name" {
  type    = string
  default = "novalisaks99"
}

variable "aks_node_size" {
  type    = string
  default = "Standard_D2as_v6" # Change to "Standard_B2s" if you want 4 GB RAM to save Free Trial credits
}
