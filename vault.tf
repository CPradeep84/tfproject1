data "azurerm_key_vault" "mywinvault" {
  name                = "pradeep-key-vault" #replace this with your vault name
  resource_group_name = "pradeep-vault"     #repalce this with your vault resouorce group
}

#lets check it is reading the vault or not
output "key_vault_id" {
  value = data.azurerm_key_vault.mywinvault

}

data "azurerm_key_vault_secret" "mysecret" {
  name         = "pradeep-secret" #change it with your secret name
  key_vault_id = data.azurerm_key_vault.mywinvault.id
}