resource "azurerm_resource_group" "webapp" {
  name     = "pike-linux-webapp"
  location = "uk south"
  tags     = var.common_tags
}
