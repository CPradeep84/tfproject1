#Hi
resource "azurerm_linux_virtual_machine" "web_vm" {
  for_each            = var.instance
  name                = "${local.name_prefix}-${each.key}vm"
  location            = azurerm_resource_group.myrg.location
  resource_group_name = azurerm_resource_group.myrg.name
  size                = var.vm_instance_size["development"]
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.web_nic[each.key].id, #public ip private ip and nsg
  ]
  #admin_password = "Admin@12345678"
  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
    #it is an meta argument in terraform which will look for this file in the current directory  
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app/app.sh")
}

/*
resource "azurerm_windows_virtual_machine" "myvm" {
  name                = "prad-win-vm"
  resource_group_name = azurerm_resource_group.myrg.name
  location            = azurerm_resource_group.myrg.location
  size                = "Standard_D2s_v3"

  admin_username = "azureadmin"
  #admin_password = "ChangeThisPassword123!"
  admin_password = data.azurerm_key_vault_secret.mysecret.value
  network_interface_ids = [
    azurerm_network_interface.web_nic.id #change this with your nic card
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "microsoftwindowsdesktop"
    offer     = "windows-11"
    sku       = "win11-25h2-pro"
    version   = "latest"
  }
}
*/