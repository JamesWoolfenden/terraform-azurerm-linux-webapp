resource "azurerm_virtual_network" "webapp" {
  name                = "pike-linux-webapp"
  location            = azurerm_resource_group.webapp.location
  resource_group_name = azurerm_resource_group.webapp.name
  address_space       = ["10.0.0.0/16"]
  tags                = var.common_tags
}
