rgs = {
  rg1 = {    
    name     = "hclinfra"                      
    location = "Central India"
  }
}

stgs = {
  stg1 = {
    name                     = "hclstgs"
    location                 = "Central India"
    resource_group_name      = "hclinfra"
    account_replication_type = "GRS"
    account_tier             = "Standard"

    tags = {
      environment = "dev"
    }
  }
}

containers = {
  container1 = {
    name                 = "stg231"
    storage_account_id   = "stg1"
    container_access_type = "private"
  }
}

vnets = {
  vnet1 = {
    name                = "hclvnet1"
    location            = "Central India"
    resource_group_name = "hclinfra"
    address_space       = ["10.0.0.0/16"]

    subnets = {
      subnet1 = {
        name             = "subnet1"
        address_prefixes = ["10.0.1.0/24"]
      }

      subnet2 = {
        name             = "subnet2"
        address_prefixes = ["10.0.2.0/24"]
      }
    }
  }

  vnet2 = {
    name                = "hclvnet2"
    location            = "Central India"
    resource_group_name = "hclinfra"
    address_space       = ["10.1.0.0/16"]

    subnets = {
      subnet3 = {
        name             = "subnet3"
        address_prefixes = ["10.1.1.0/24"]
      }

      subnet4 = {
        name             = "subnet4"
        address_prefixes = ["10.1.2.0/24"]
      }
    }
  }
}

nsgs = {
  nsg1 = {
    name                = "hclnsg1"
    location            = "Central India"
    resource_group_name = "hclinfra"

    tags = {
      environment = "dev"
    }

    security_rules = {
      rule1 = {
        name                       = "test123"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }

  nsg2 = {
    name                = "hclnsg2"
    location            = "Central India"
    resource_group_name = "hclinfra"

    tags = {
      environment = "dev"
    }

    security_rules = {
      rule2 = {
        name                       = "test456"
        priority                   = 200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
}

associations = {
  association1 = {
    subnet_id                 = "subnet1"
    network_security_group_id = "nsg1"
  }

  association2 = {
    subnet_id                 = "subnet2"
    network_security_group_id = "nsg2"
  }
}

subnets = {
  subnet1 = {
    name                 = "subnet1"
    virtual_network_name = "hclvnet1"
    resource_group_name  = "hclinfra"
  }

  subnet2 = {
    name                 = "subnet2"
    virtual_network_name = "hclvnet1"
    resource_group_name  = "hclinfra"
  }
}

peerings = {
  peering1 = {
    name                      = "vnet1-to-vnet2"
    resource_group_name       = "hclinfra"
    virtual_network_name      = "hclvnet1"
    remote_virtual_network_id = "vnet2"
  }

  peering2 = {
    name                      = "vnet2-to-vnet1"
    resource_group_name       = "hclinfra"
    virtual_network_name      = "hclvnet2"
    remote_virtual_network_id = "vnet1"
  }
}

pips = {
  pip1 = {
    name               = "hclpip"
  resource_group_name = "hclinfra"
  location            = "Central India"
  allocation_method   = "Static"

  tags = {
    environment = "dev"
  }
  }
   pip2 = {
    name               = "hclpip1"
  resource_group_name = "hclinfra"
  location            = "Central India"
  allocation_method   = "Static"

  tags = {
    environment = "dev"
  }
  }
}

nics = {
  nic1 = {
     name = "hclnic"
  resource_group_name = "hclinfra"
  location = "Central India"
  ip_configurations = {
    ipconfig1 = {
      name                          = "ipconfig1"
      subnet_id                     = "subnet1"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "pip1"
    }
  }
  }
   nic2 = {
     name = "hclnic1"
  resource_group_name = "hclinfra"
  location = "Central India"
  ip_configurations = {
    ipconfig2 = {
      name                          = "ipconfig2"
      subnet_id                     = "subnet2"
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = "pip2"
    }
  }
  }
}

vms = {
  vm1 = {
    name                            = "frnotendvm"
    resource_group_name             = "hclinfra"
    location                        =  "Central India"
    size                            = "Standard_D2as_v5"
    admin_username                  = "abc"
    admin_password                  = "ramshayam@1234"
    network_interface_ids           = "nic1"
    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }
    vm2 = {
     name                            = "backendvm"
    resource_group_name             = "hclinfra"
    location                        =  "Central India"
    size                            = "Standard_D2as_v5"
    admin_username                  = "abc"
    admin_password                  = "ramshayam@1234"
    network_interface_ids           = "nic2"
    disable_password_authentication = false
    caching                         = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    publisher                       = "Canonical"
    offer                           = "0001-com-ubuntu-server-jammy"
    sku                             = "22_04-lts"
    version                         = "latest"
  }
}