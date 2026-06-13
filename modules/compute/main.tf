locals {
  vm_instances = {
    # Loop to create VM instances based on the vm_count variable. The key of each instance will be a string like "1", "2", etc., 
    # and the value will be an object containing the index and the name of the VM.
    # vm_instances = {
    #   "1" = {
    #     index = 1
    #     name  = "centralus-win-vm-01"
    #   }

    #   "2" = {
    #     index = 2
    #     name  = "centralus-win-vm-02"
    #   }

    #   "3" = {
    #     index = 3
    #     name  = "centralus-win-vm-03"
    #   }
    # }
    for index in range(var.windows_vm_pattern.vm_count) :
    tostring(index + 1) => {
      index = index + 1
      name  = format("%s-%02d", var.windows_vm_pattern.name_prefix, index + 1)
    }
  }

  merged_tags = merge(
    var.context,
    var.windows_vm_pattern.tags
  )
  # Determine if public IPs should be created based on the presence of the public_ip configuration in the windows_vm_pattern variable.
  public_ip_enabled = try(var.windows_vm_pattern.public_ip.enabled, false)


  # check whether data_disks is empty or not
  data_disks_flattened = length(var.windows_vm_pattern.data_disks) == 0 ? {} : merge([
    # vm_key is the map key for the VM inside local.vm_instances.
    # vm_key = "1"
    # vm = {
    #   index = 1
    #   name  = "centralus-win-vm-01"
    # }
    for vm_key, vm in local.vm_instances : {
      # disk_key is the map key for the data disk inside var.windows_vm_pattern.data_disks.
      for disk_key, disk in var.windows_vm_pattern.data_disks :
      # vm_key   = key from local.vm_instances map
      # disk_key = key from data_disks map
      "${vm_key}-${disk_key}" => merge(disk , {
        vm_key  = vm_key
        vm_name = vm.name
      })
    }
  ]...)

  extensions_flattened = length(var.windows_vm_pattern.extensions) == 0 ? {} : merge([
    for vm_key, vm in local.vm_instances : {
      for extension_key, extension in var.windows_vm_pattern.extensions :
      "${vm_key}-${extension_key}" => merge(extension, {
        vm_key  = vm_key
        vm_name = vm.name
      })
    }
  ]...)

  gallery_applications_flattened = length(var.windows_vm_pattern.gallery_applications) == 0 ? {} : merge([
    for vm_key, vm in local.vm_instances : {
      for app_key, app in var.windows_vm_pattern.gallery_applications :
      "${vm_key}-${app_key}" => merge(app, {
        vm_key  = vm_key
        vm_name = vm.name
      })
    }
  ]...)
}

resource "azurerm_public_ip" "this" {
  for_each = local.public_ip_enabled ? local.vm_instances : {}

  name                = "${each.value.name}-pip"
  resource_group_name = var.resource_group_name
  location            = var.location

  allocation_method       = var.windows_vm_pattern.public_ip.allocation_method
  sku                     = var.windows_vm_pattern.public_ip.sku
  sku_tier                = var.windows_vm_pattern.public_ip.sku_tier
  domain_name_label       = var.windows_vm_pattern.public_ip.domain_name_label == null ? null : "${var.windows_vm_pattern.public_ip.domain_name_label}-${each.key}"
  idle_timeout_in_minutes = var.windows_vm_pattern.public_ip.idle_timeout_in_minutes

  tags = local.merged_tags
}

resource "azurerm_network_interface" "this" {
  for_each = local.vm_instances


  name                = "${each.value.name}-${var.windows_vm_pattern.nic.name_suffix}"
  resource_group_name = var.resource_group_name
  location            = var.location

  accelerated_networking_enabled = var.windows_vm_pattern.nic.enable_accelerated_networking
  ip_forwarding_enabled          = var.windows_vm_pattern.nic.enable_ip_forwarding
  internal_dns_name_label        = var.windows_vm_pattern.nic.internal_dns_name_label == null ? null : "${var.windows_vm_pattern.nic.internal_dns_name_label}-${each.key}"
  dns_servers                    = var.windows_vm_pattern.nic.dns_servers

  ip_configuration {
    name                          = var.windows_vm_pattern.ip_configuration.name
    subnet_id                     = var.vm_subnet_id
    private_ip_address_allocation = var.windows_vm_pattern.ip_configuration.private_ip_address_allocation
    private_ip_address            = var.windows_vm_pattern.ip_configuration.private_ip_address
    private_ip_address_version    = var.windows_vm_pattern.ip_configuration.private_ip_address_version
    primary                       = var.windows_vm_pattern.ip_configuration.primary
    public_ip_address_id          = local.public_ip_enabled ? azurerm_public_ip.this[each.key].id : null
  }

  tags = local.merged_tags
}

resource "azurerm_windows_virtual_machine" "this" {
  for_each = local.vm_instances

  # each.key = "1"
  # each.value = {
  #   index = 1
  #   name  = "centralus-win-vm-01"
  # }

  name                = each.value.name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.windows_vm_pattern.size

  admin_username = var.windows_vm_pattern.admin_username
  admin_password = var.admin_password

  computer_name = var.windows_vm_pattern.computer_name_prefix == null ? replace(each.value.name, "-", "") : format("%s%02d", var.windows_vm_pattern.computer_name_prefix, each.value.index)

  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]

  custom_data = var.windows_vm_pattern.custom_data

  license_type = var.windows_vm_pattern.license_type
  timezone     = var.windows_vm_pattern.timezone
  zone         = var.windows_vm_pattern.zone

  availability_set_id          = var.windows_vm_pattern.availability_set_id
  proximity_placement_group_id = var.windows_vm_pattern.proximity_placement_group_id
  dedicated_host_id            = var.windows_vm_pattern.dedicated_host_id
  dedicated_host_group_id      = var.windows_vm_pattern.dedicated_host_group_id

  encryption_at_host_enabled = var.windows_vm_pattern.encryption_at_host_enabled
  secure_boot_enabled        = var.windows_vm_pattern.secure_boot_enabled
  vtpm_enabled               = var.windows_vm_pattern.vtpm_enabled
  patch_mode                 = var.windows_vm_pattern.patch_mode
  provision_vm_agent         = var.windows_vm_pattern.provision_vm_agent
  allow_extension_operations = var.windows_vm_pattern.allow_extension_operations

  source_image_reference {
    publisher = var.windows_vm_pattern.source_image_reference.publisher
    offer     = var.windows_vm_pattern.source_image_reference.offer
    sku       = var.windows_vm_pattern.source_image_reference.sku
    version   = var.windows_vm_pattern.source_image_reference.version
  }

  os_disk {
    name                            = "${each.value.name}-${var.windows_vm_pattern.os_disk.name_suffix}"
    caching                         = var.windows_vm_pattern.os_disk.caching
    storage_account_type            = var.windows_vm_pattern.os_disk.storage_account_type
    disk_size_gb                    = var.windows_vm_pattern.os_disk.disk_size_gb
    write_accelerator_enabled       = var.windows_vm_pattern.os_disk.write_accelerator_enabled
    disk_encryption_set_id          = var.windows_vm_pattern.os_disk.disk_encryption_set_id
    secure_vm_disk_encryption_set_id = var.windows_vm_pattern.os_disk.secure_vm_disk_encryption_set_id
    security_encryption_type        = var.windows_vm_pattern.os_disk.security_encryption_type
  }

  dynamic "identity" {
    for_each = var.windows_vm_pattern.identity == null ? [] : [var.windows_vm_pattern.identity]

    content {
      type         = identity.value.type
      identity_ids = identity.value.identity_ids
    }
  }

  dynamic "boot_diagnostics" {
    for_each = var.windows_vm_pattern.boot_diagnostics == null ? [] : [var.windows_vm_pattern.boot_diagnostics]

    content {
      storage_account_uri = boot_diagnostics.value.storage_account_uri
    }
  }

  dynamic "secret" {
    for_each = var.windows_vm_pattern.secrets

    content {
      key_vault_id = secret.value.key_vault_id

      dynamic "certificate" {
        for_each = secret.value.certificates

        content {
          url   = certificate.value.url
          store = certificate.value.store
        }
      }
    }
  }

  tags = local.merged_tags

  depends_on = [
    azurerm_network_interface.this
  ]
}

resource "azurerm_managed_disk" "data_disk" {
  for_each = local.data_disks_flattened

  name                 = "${each.value.vm_name}-${each.value.name_suffix}"
  location             = var.location
  resource_group_name  = var.resource_group_name
  storage_account_type = each.value.storage_account_type
  create_option        = each.value.create_option
  disk_size_gb         = each.value.disk_size_gb
  zone                 = each.value.zone

  tags = local.merged_tags
}

resource "azurerm_virtual_machine_data_disk_attachment" "this" {
  for_each = local.data_disks_flattened

  managed_disk_id    = azurerm_managed_disk.data_disk[each.key].id
  virtual_machine_id = azurerm_windows_virtual_machine.this[each.value.vm_key].id
  lun                = each.value.lun
  caching            = each.value.caching
}

resource "azurerm_virtual_machine_extension" "this" {
  for_each = local.extensions_flattened

  name                       = each.value.name
  virtual_machine_id         = azurerm_windows_virtual_machine.this[each.value.vm_key].id
  publisher                  = each.value.publisher
  type                       = each.value.type
  type_handler_version       = each.value.type_handler_version
  auto_upgrade_minor_version = each.value.auto_upgrade_minor_version

  settings           = each.value.settings
  protected_settings = each.value.protected_settings

  tags = local.merged_tags
}

resource "azurerm_dev_test_global_vm_shutdown_schedule" "this" {
  for_each = var.windows_vm_pattern.shutdown_schedule.enabled ? local.vm_instances : {}

  virtual_machine_id    = azurerm_windows_virtual_machine.this[each.key].id
  location              = var.location
  enabled               = true
  daily_recurrence_time = var.windows_vm_pattern.shutdown_schedule.daily_recurrence_time
  timezone              = var.windows_vm_pattern.shutdown_schedule.timezone

  notification_settings {
    enabled         = try(var.windows_vm_pattern.shutdown_schedule.notification_settings.enabled, false)
    time_in_minutes = try(var.windows_vm_pattern.shutdown_schedule.notification_settings.time_in_minutes, 30)
    webhook_url     = try(var.windows_vm_pattern.shutdown_schedule.notification_settings.webhook_url, null)
    email           = try(var.windows_vm_pattern.shutdown_schedule.notification_settings.email, null)
  }

  tags = local.merged_tags
}

resource "azurerm_virtual_machine_gallery_application_assignment" "this" {
  for_each = local.gallery_applications_flattened

  gallery_application_version_id = each.value.gallery_application_version_id
  virtual_machine_id             = azurerm_windows_virtual_machine.this[each.value.vm_key].id
  configuration_blob_uri         = each.value.configuration_blob_uri
  order                          = each.value.order
  tag                            = each.value.tag
}

# Install IIS on the VMs using Custom Script Extension
# The Custom Script Extension allows you to run a script on the VM after it is provisioned. 
# In this case, we will use it to install IIS and create a simple index.html page that displays a message with the VM number.
resource "azurerm_virtual_machine_extension" "install_iis" {
  for_each = local.vm_instances

  name                 = "${each.value.name}-install-iis"
  virtual_machine_id   = azurerm_windows_virtual_machine.this[each.key].id
  publisher            = "Microsoft.Compute"     # The publisher of the extension, for Custom Script Extension, it is "Microsoft.Compute"
  type                 = "CustomScriptExtension" # The type of the extension, for Custom Script Extension, it is "CustomScriptExtension"
  type_handler_version = "1.10"                  # The version of the extension handler, for Custom Script Extension, it is "1.10"

  # The settings for the Custom Script Extension, we will use the commandToExecute property to run a PowerShell command that installs IIS and creates an index.html page.
  settings = jsonencode({
    commandToExecute = "powershell -ExecutionPolicy Unrestricted -Command \"Install-WindowsFeature -Name Web-Server -IncludeManagementTools; Set-Content -Path C:\\inetpub\\wwwroot\\index.html -Value '<h1>Hello from ${each.value.name}</h1>'\""
  })

  tags = local.merged_tags
}