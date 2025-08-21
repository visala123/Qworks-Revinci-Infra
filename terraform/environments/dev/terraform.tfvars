rg_name  = "rg-dev-aks"
location = "eastus"

tags = {
  environment = "dev"
  owner       = "platform-team"
}

# VNet
vnet_name              = "vnet-dev"
vnet_address_space     = ["10.20.0.0/16"]
aks_subnet_name        = "snet-aks"
aks_subnet_prefixes    = ["10.20.1.0/24"]
bastion_subnet_name    = "snet-bastion"
bastion_subnet_prefixes= ["10.20.2.0/24"]

enable_bastion_ssh_inbound = true
bastion_ssh_source_ranges  = ["YOUR.PUBLIC.IP.ADDR/32"] # replace!

# ACR
acr_name = "devacrrevinci" # ensure global uniqueness yourself
acr_sku  = "Basic"

# Log Analytics / Monitor
log_analytics_workspace_name = "law-dev-aks"
log_analytics_sku            = "Standalone"
log_analytics_retention_days = 7
enable_azure_monitor         = true

# Bastion VM
bastion_name                = "vm-bastion-dev"
bastion_vm_size             = "Standard_B2s"
bastion_admin_username      = "azureuser"
#bastion_ssh_public_key_path = "~/.ssh/id_rsa.pub"

# AKS
aks_name           = "aks-dev"
aks_dns_prefix     = "aksdev"
kubernetes_version = "1.32"     # pick a supported version in your region
network_plugin     = "azure"
service_cidr       = "10.21.0.0/16"
dns_service_ip     = "10.21.0.10"

system_node_count  = 1
system_vm_size     = "Standard_B2s"  # "Standard_DS2_v2"

user_node_count    = 1
user_vm_size       = "Standard_B2s"  #"Standard_DS3_v2"

# Outbound
managed_outbound_ip_count          = 1
grant_network_contributor_on_subnet = true

