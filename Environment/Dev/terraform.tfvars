rgs = {
  rg1 = {
    name     = "devd-rg-ci"
    location = "centralindia"
  }
}

vnets = {
  vnet = {
    name                = "devd-vnet-ci"
    location            = "centralindia"
    resource_group_name = "rg-apple"
  address_space = ["10.120.0.0/16"]
  }
}
subnets = {
  subnet1 = {
  name      = "devd-subnets-ci"
  rg_name   = "devd-rg-ci"
  vnet_name = "devd-vnet-ci"
  address_prefixes = ["10.120.1.0/24"]
}
}
vms = {
  vm1 = {
    subnet_name = "devd-subnets-ci"
    vnet_name   = "devd-vnet-ci"
    rg_name     = "devd-rg-ci"
    nic_name    = "devd-nic-ci"
    location    = "centralindia"
    vm_name     = "devd-vm-ci"
    vm_size     = "Standard_B2as_v2"
    pip_name    = "devd-pip-ci"
    nsg_name = "devd-nsg-ci"
  }
}