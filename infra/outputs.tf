output "internal_app_fqdn" {
  description = "Private FQDN accessible only inside the corporate VNet"
  value       = "https://${azurerm_container_app.rag_app.ingress[0].fqdn}"
}

output "internal_static_ip" {
  description = "Private static IP of the internal load balancer"
  value       = azurerm_container_app_environment.env.static_ip_address
}

output "ai_search_endpoint" {
  value = "https://${azurerm_search_service.search.name}.search.windows.net"
}

output "storage_account_name" {
  value = azurerm_storage_account.st.name
}

output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}
