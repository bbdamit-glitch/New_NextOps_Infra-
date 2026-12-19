  data "azurerm_key_vault" "this" {
  name                = "amitlockandkey"
  resource_group_name = "vm-rg"
}
data "azurerm_key_vault_secret" "user" {
  name         = "username"
  key_vault_id = data.azurerm_key_vault.this.id
}
data "azurerm_key_vault_secret" "pass" {
  name         = "password"
  key_vault_id = data.azurerm_key_vault.this.id
}

data "azurerm_subnet" "this" {
  for_each = var.vms
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

resource "azurerm_network_interface" "this" {
  for_each = var.vms
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.this[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.this[each.key].id
  }
}

resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.vms
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.vm_size
  admin_username      = data.azurerm_key_vault_secret.user.value
  admin_password = data.azurerm_key_vault_secret.pass.value
  network_interface_ids = [azurerm_network_interface.this[each.key].id,]
  disable_password_authentication = false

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
  custom_data = base64encode(<<-EOF
    #cloud-config
    package_update: true
    packages:
      - nginx

    runcmd:
      - systemctl enable nginx
      - systemctl start nginx
  EOF
  )
}

resource "azurerm_public_ip" "this" {
  for_each = var.vms
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = "Static"
}
resource "azurerm_network_security_group" "this" {
  for_each = var.vms
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

 security_rule {
    name                       = "ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
 }
 
 security_rule {
    name                       = "ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
 }
 }
 