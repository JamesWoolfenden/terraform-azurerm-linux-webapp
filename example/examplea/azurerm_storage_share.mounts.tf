resource "azurerm_storage_share" "mounts" {
  name               = "pike"
  storage_account_id = azurerm_storage_account.mounts.id
  quota              = 50
}
