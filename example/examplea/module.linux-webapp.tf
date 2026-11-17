module "linux-webapp" {
  source      = "../../"
  common_tags = var.common_tags
  name        = "pike-linux-webapp"
  rg_name     = azurerm_resource_group.webapp.name
  location    = azurerm_resource_group.webapp.location

  virtual_network_subnet_id = azurerm_subnet.integration.id

  storage_mounts = [{
    name         = "shady"
    account_name = azurerm_storage_account.mounts.name
    share_name   = azurerm_storage_share.mounts.name
    access_key   = azurerm_storage_account.mounts.primary_access_key
    mount_path   = "/mounts/shady"
  }]

  slots = {
    staging = {}
  }
}
