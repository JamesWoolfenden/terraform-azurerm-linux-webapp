output "web_app" {
  description = "The Linux Web App"
  value       = azurerm_linux_web_app.this
  sensitive   = true
}

output "slots" {
  description = "The Linux Web App deployment slots"
  value       = azurerm_linux_web_app_slot.this
  sensitive   = true
}

output "service_plan" {
  description = "The service plan, if created by the module"
  value       = one(azurerm_service_plan.this)
}

output "principal_id" {
  description = "The principal ID of the system assigned managed identity"
  value       = azurerm_linux_web_app.this.identity[0].principal_id
}
