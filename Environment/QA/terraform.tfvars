rgs = {
  rg1 = {
    name     = "qa-rg-ci"
    location = "centralindia"
  }
}

vnets = {
  vnet = {
    name                = "qa-vnet-ci"
    location            = "centralindia"
    resource_group_name = "rg-apple"
  address_space = ["10.120.0.0/16"]
  }
}
subnets = {
  subnet1 = {
  name      = "qa-subnets-ci"
  rg_name   = "qa-rg-ci"
  vnet_name = "qa-vnet-ci"
  address_prefixes = ["10.120.1.0/24"]
}
}
vms = {
  vm1 = {
    subnet_name = "qa-subnets-ci"
    vnet_name   = "qa-vnet-ci"
    rg_name     = "qa-rg-ci"
    nic_name    = "qa-nic-ci"
    location    = "centralindia"
    vm_name     = "qa-vm-ci"
    vm_size     = "Standard_B2as_v2"
    pip_name    = "qa-pip-ci"
    nsg_name = "qa-nsg-ci"
  }
}