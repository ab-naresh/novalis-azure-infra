output "resource_group_name" {
  value = azurerm_resource_group.novalis_rg.name
}

output "acr_login_server" {
  value = azurerm_container_registry.novalis_acr.login_server
}

output "aks_cluster_name" {
  value = azurerm_kubernetes_cluster.novalisaks99.name
}
