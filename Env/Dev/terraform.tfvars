rgs = {
  rg-1 = {
    name     = "dev-rg"
    location = "eastus"
  }
}

vnets = {
  vnet-1 = {
    name                = "dev-vnet"
    location            = "eastus"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet-1 = {
    name                 = "Public_Subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet-2 = {
    name                 = "Private_Subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

pips = {
  pip-1 = {
    name                = "Public_IP"
    resource_group_name = "dev-rg"
    location            = "eastus"
    allocation_method   = "Static"

    tags = {
      environment = "Dev"
    }
  }
  pip-2 = {
    name                = "Private_IP"
    resource_group_name = "dev-rg"
    location            = "eastus"
    allocation_method   = "Static"

    tags = {
      environment = "Dev"
    }
  }
}

nics = {
  nic-1 = {
    name                          = "public_nic"
    location                      = "eastus"
    resource_group_name           = "dev-rg"
    ip_name                       = "internal"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "Public_Subnet"
    virtual_network_name          = "dev-vnet"
    pip_name                      = "Public_IP"
  }
  nic-2 = {
    name                          = "private_nic"
    location                      = "eastus"
    resource_group_name           = "dev-rg"
    ip_name                       = "internal"
    private_ip_address_allocation = "Dynamic"
    subnet_name                   = "Private_Subnet"
    virtual_network_name          = "dev-vnet"
    pip_name                      = "Private_IP"
  }
}

vms = {
  vm-1 = {
    name                            = "Web-Tier-VM"
    resource_group_name             = "dev-rg"
    location                        = "eastus"
    size                            = "Standard_D2als_v7"
    admin_username                  = "azureuser"
    admin_password                  = "azureuser@123"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "ubuntu-24_04-lts"
    sku                             = "server"
    version                         = "latest"
    nic_name                        = "public_nic"
    disable_password_authentication = "false"
  }

  vm-2 = {
    name                            = "App-Tier-VM"
    resource_group_name             = "dev-rg"
    location                        = "eastus"
    size                            = "Standard_D2als_v7"
    admin_username                  = "azureuser"
    admin_password                  = "azureuser@123"
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "ubuntu-24_04-lts"
    sku                             = "server"
    version                         = "latest"
    nic_name                        = "private_nic"
    disable_password_authentication = "false"
  }

}

stas = {
  sta-1 = {
    name                     = "keycloakaccountfortest"
    location                 = "eastus"
    resource_group_name      = "dev-rg"
    account_replication_type = "LRS"
    account_tier             = "Standard"
  }
}

conts = {
  cont-1 = {
    name                  = "thisisjusttest"
    container_access_type = "private"
    storage_name          = "keycloakaccountfortest"
    resource_group_name   = "dev-rg"
  }
}


bastions = {
  bastion-subnet = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.3.0/24"]
  }
}


pips_new = {
  pip = {
    name                = "bastion_pip"
    location            = "eastus"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

bastion_host = {
  bastion_1 = {
    name                 = "azure_bastion"
    location             = "eastus"
    resource_group_name  = "dev-rg"
    ip_name              = "configuration"
    subnet_name          = "AzureBastionSubnet"
    virtual_network_name = "dev-vnet"
    pip_name             = "bastion_pip"
  }
}