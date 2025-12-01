#===============================================================================
# vSphere Provider
#===============================================================================
#https://github.com/terraform-providers/terraform-provider-vsphere/releases

terraform {
  required_version = "~> 0.14.0"
  required_providers {
    #vsphere = "~> 1.24.0"
    vsphere = "~> 1.12.0"

  }
}
provider "vsphere" {
  vsphere_server = var.vsphere_vcenter
  user           = var.vsphere_user
  password       = var.vsphere_password

  allow_unverified_ssl = var.vsphere_unverified_ssl
}
data "vsphere_datacenter" "dc" {
  name = var.vsphere_datacenter
}
# folders
resource "vsphere_folder" "development" {
  path          = "development"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}
resource "vsphere_folder" "staging" {
  path          = "staging"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}

resource "vsphere_folder" "production" {
  path          = "production"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}

resource "vsphere_folder" "cis-development" {
  depends_on    = [vsphere_folder.development, vsphere_folder.staging, vsphere_folder.production]
  path          = "${var.vsphere_folder_development}/cis"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}
resource "vsphere_folder" "cis-staging" {
  depends_on    = [vsphere_folder.development, vsphere_folder.staging, vsphere_folder.production]
  path          = "${var.vsphere_folder_staging}/cis"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}
resource "vsphere_folder" "cis-production" {
  depends_on    = [vsphere_folder.development, vsphere_folder.staging, vsphere_folder.production]
  path          = "${var.vsphere_folder_production}/cis"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}
# tags
resource "vsphere_tag_category" "Application" {
  name        = "Application1"
  cardinality = "SINGLE"
  description = "Managed by Terraform"

  associable_types = [
    "VirtualMachine",
    "Datastore",
  ]
}
resource "vsphere_tag_category" "Environment" {
  name        = "Environment1"
  cardinality = "SINGLE"
  description = "Managed by Terraform"

  associable_types = [
    "VirtualMachine",
    "Datastore",
  ]
}
resource "vsphere_tag" "development" {
  name        = vsphere_folder.development.path
  category_id = vsphere_tag_category.Environment.id
  description = "Managed by Terraform"
}
resource "vsphere_tag" "staging" {
  name        = vsphere_folder.staging.path
  category_id = vsphere_tag_category.Environment.id
  description = "Managed by Terraform"
}
resource "vsphere_tag" "production" {
  name        = vsphere_folder.production.path
  category_id = vsphere_tag_category.Environment.id
  description = "Managed by Terraform"
}
# creds
locals {
  bigip_admin_password = var.bigip_admin_password != "" ? var.bigip_admin_password : random_password.password.result
  bigip_root_password  = var.bigip_root_password != "" ? var.bigip_root_password : random_password.password.result
}

# Deploy cis east
module "cis-east" {
  depends_on = [vsphere_folder.cis-development]
  source     = "./modules/bigip"
  # vsphere
  vsphere_datacenter  = var.vsphere_datacenter
  vsphere_cluster     = var.vsphere_cluster
  vsphere_folder_env  = var.vsphere_folder_development
  vm_tags_application = vsphere_tag_category.Application.id
  vm_tags_environment = vsphere_tag.staging.id
  # instance
  atc_config      = var.atc_config["east"]
  vm_name         = var.atc_config["east"].bigip-01.name
  vm_folder       = var.vm_bigip_folder_name
  vm_cpu          = var.vm_bigip_cpu
  vm_memory       = var.vm_bigip_memory
  vm_disk_size    = var.vm_bigip_disk_size
  vm_template     = var.vm_template_bigip_name
  vm_domain       = var.atc_config["east"].bigip-01.domain
  vm_datastore1   = var.vm_datastore1
  vm_datastore2   = var.vm_datastore2
  vm_mgmt_ip1     = var.atc_config["east"].bigip-01.mgmtIp
  vm_mgmt_ip2     = var.atc_config["east"].bigip-02.mgmtIp
  vm_mgmt_netmask = var.atc_config["east"].bigip-01.mgmt_netmask
  vm_mgmt_gw      = var.atc_config["east"].bigip-01.mgmt_gw
  vm_linked_clone = var.vm_linked_clones
  # networks
  vm_networks = var.networks["east"]
  # admin
  bigip_admin_password = local.bigip_admin_password
  bigip_root_password  = local.bigip_root_password
  dns_server_list      = var.dnsServerListEast
  license1             = var.license1
  license2             = var.license2
}

# Deploy cis west
module "cis-west" {
  depends_on = [vsphere_folder.cis-development]
  source     = "./modules/bigip"
  # vsphere
  vsphere_datacenter  = var.vsphere_datacenter
  vsphere_cluster     = var.vsphere_cluster
  vsphere_folder_env  = var.vsphere_folder_development
  vm_tags_application = vsphere_tag_category.Application.id
  vm_tags_environment = vsphere_tag.staging.id
  # instance
  atc_config      = var.atc_config["west"]
  vm_name         = var.atc_config["west"].bigip-01.name
  vm_folder       = var.vm_bigip_folder_name
  vm_cpu          = var.vm_bigip_cpu
  vm_memory       = var.vm_bigip_memory
  vm_disk_size    = var.vm_bigip_disk_size
  vm_template     = var.vm_template_bigip_name
  vm_domain       = var.atc_config["west"].bigip-01.domain
  vm_datastore1   = var.vm_datastore1
  vm_datastore2   = var.vm_datastore2
  vm_mgmt_ip1     = var.atc_config["west"].bigip-01.mgmtIp
  vm_mgmt_ip2     = var.atc_config["west"].bigip-02.mgmtIp
  vm_mgmt_netmask = var.atc_config["west"].bigip-01.mgmt_netmask
  vm_mgmt_gw      = var.atc_config["west"].bigip-01.mgmt_gw
  vm_linked_clone = var.vm_linked_clones
  # networks
  vm_networks = var.networks["west"]
  # admin
  bigip_admin_password = local.bigip_admin_password
  bigip_root_password  = local.bigip_root_password
  dns_server_list      = var.dnsServerListWest
  license1             = var.license3
  license2             = var.license4
}

// # Deploy gtm
// module "gtm" {
//   depends_on = [vsphere_folder.cis-devop]
//   source     = "./modules/gtm"
//   // vm_domain = "vin-lab.com"
//   // f5vm01_mgmt "192.168.20.53"
//   // vm_datastore = "synology2_ssd"
//   // vsphere_cluster = "BladeCenter"
//   vsphere_datacenter   = var.vsphere_datacenter
//   vsphere_cluster      = var.vsphere_cluster
//   vsphere_folder_env   = var.vsphere_folder_staging
//   vm_tags_application  = vsphere_tag_category.Application.id
//   vm_tags_environment  = vsphere_tag.staging.id
//   bigip_admin_password = local.bigip_admin_password
//   vm_root_password     = local.bigip_root_password
// }
