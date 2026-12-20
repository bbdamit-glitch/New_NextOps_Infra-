rgs = {
  rg1 = {
    name     = "prod-rg-ci"
    location = "centralindia"
  }
}

vnets = {
  vnet = {
    name                = "prod-vnet-ci"
    location            = "centralindia"
    resource_group_name = "rg-apple"
  address_space = ["10.120.0.0/16"]
  }
}
subnets = {
  subnet1 = {
  name      = "prod-subnets-ci"
  rg_name   = "prod-rg-ci"
  vnet_name = "prod-vnet-ci"
  address_prefixes = ["10.120.1.0/24"]
}
}
vms = {
  vm1 = {
    subnet_name = "prod-subnets-ci"
    vnet_name   = "prod-vnet-ci"
    rg_name     = "prod-rg-ci"
    nic_name    = "prod-nic-ci"
    location    = "centralindia"
    vm_name     = "prod-vm-ci"
    vm_size     = "Standard_B2as_v2"
    pip_name    = "prod-pip-ci"
    nsg_name = "prod-nsg-ci"
  }
}