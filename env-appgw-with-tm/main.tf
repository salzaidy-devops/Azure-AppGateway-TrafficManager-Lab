
resource "azurerm_resource_group" "vm_rg" {
  name     = "${local.context.project}-vm-rg"
  location = var.location
  tags     = local.context
}


module "network" {
  source = "./modules/network"

  context             = local.context
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = var.location

  vnet_pattern = var.vnet_pattern

}


module "compute" {
  source = "./modules/compute"

  context             = local.context
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = var.location
  vm_subnet_id = module.network.vm_subnet_id

  virtual_machines = var.virtual_machines
  
}


module "app_gateway" {
  source = "./modules/app_gateway"

  context             = local.context
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = var.location
  app_gateway_subnet_id = module.network.app_gateway_subnet_id  

  app_gateway_pattern = var.app_gateway_pattern

  backend_private_ips = [
    for key, vm in module.compute.virtual_machines :
    vm.private_ip_address
  ]
}






module "traffic_manager" {
  source = "./modules/traffic_manager"

  context             = local.context
  resource_group_name = azurerm_resource_group.vm_rg.name

  # pass the public IP resource ID, not the public IP address.
  # app_gateway_public_ip_id = module.app_gateway.app_gateway_public_ip_id
    traffic_manager_pattern = var.traffic_manager_pattern


    app_gateway_endpoints = {

      centralus = {
        name               = "centralus-appgw-endpoint"
        target_resource_id = module.app_gateway_centralus.app_gateway_public_ip_id
        priority           = 1
        weight             = 100
      }

      # eastus = {
      #   name               = "eastus-appgw-endpoint"
      #   target_resource_id = module.app_gateway_eastus.app_gateway_public_ip_id
      #   priority           = 2
      #   weight             = 100
      # }
  }

  
}











/*
##. **** below code is an alternative way to associate the VMs with the Application Gateway backend pool using the azurerm_application_gateway_backend_address_pool resource and azurerm_network_interface_backend_address_pool_association resource, you can choose either method based on your preference. ****
## That is generally for Azure Load Balancer, not Application Gateway. 

resource "azurerm_application_gateway_backend_address_pool" "app_gateway_backend_pool" {
  name                = "vm-backend-Pool"
  resource_group_name = azurerm_resource_group.vm_rg.name
  application_gateway_name = azurerm_application_gateway.app_gateway.name

  dynamic "backend_address" {
    for_each = azurerm_network_interface.vm_nic

    content {
      ip_address = backend_address.value.ip_configuration[0].private_ip_address
    }
  }
}

resource "azurerm_network_interface_backend_address_pool_association" "vm_backend_assoc" {
  count = var.vm_count

  network_interface_id = azurerm_network_interface.vm_nic[count.index].id
  ip_configuration_name = "ipconfig1" # The name of the IP configuration on the network interface that we want to associate with the backend address pool, in this case, it is "ipconfig1" which is the default name for the first IP configuration.
  backend_address_pool_id = azurerm_application_gateway_backend_address_pool.app_gateway_backend_pool.id # The ID of the backend address pool that we want to associate with the network interface.
}





resource "azurerm_network_security_group" "app_gateway_nsg" {
  name                = "${local.context.project}-app-gateway-nsg"
  location            = azurerm_resource_group.vm_rg.location
  resource_group_name = azurerm_resource_group.vm_rg.name
  tags                = local.context
}   

resource "azurerm_subnet_network_security_group_association" "app_gateway_subnet_nsg_assoc" {
  subnet_id                 = azurerm_subnet.app_gateway_subnet.id
  network_security_group_id = azurerm_network_security_group.app_gateway_nsg.id
}




resource "azurerm_network_security_group" "bastion_nsg" {
  name                = "${local.context.project}-bastion-nsg"
  location            = azurerm_resource_group.vm_rg.location
  resource_group_name = azurerm_resource_group.vm_rg.name
  tags                = local.context
}

resource "azurerm_subnet_network_security_group_association" "bastion_subnet_nsg_assoc" {
  subnet_id                 = azurerm_subnet.bastion_subnet.id
  network_security_group_id = azurerm_network_security_group.bastion_nsg.id
}


resource "azurerm_public_ip" "bastion_public_ip" {
  name                = "${local.context.project}-bastion-public-ip"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.context
}

resource "azurerm_bastion_host" "bastion_host" {
  name                = "${local.context.project}-bastion-host"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
  dns_name            = "${local.context.project}-bastion"
  ip_configuration {
    name                 = "${local.context.project}-bastion-ip-config"
    subnet_id            = azurerm_subnet.bastion_subnet.id
    public_ip_address_id = azurerm_public_ip.bastion_public_ip.id
  }
}
*/