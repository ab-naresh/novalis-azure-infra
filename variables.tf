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

variable "node_vm_size" {
  description = "AKS node VM size"
  type        = string
  default     = "Standard_D2as_v6"
}

variable "node_count" {
  description = "Number of AKS nodes"
  type        = number
  default     = 2
}

variable "max_pods" {
  description = "Maximum pods per node"
  type        = number
  default     = 8
}

variable "os_disk_size_gb" {
  description = "OS disk size in GB"
  type        = number
  default     = 128
}