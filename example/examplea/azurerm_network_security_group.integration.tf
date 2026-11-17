resource "azurerm_network_security_group" "integration" {
  name                = "pike-linux-webapp-integration"
  location            = azurerm_resource_group.webapp.location
  resource_group_name = azurerm_resource_group.webapp.name
  tags                = var.common_tags
}
