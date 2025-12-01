#===============================================================================
# vSphere Data
#===============================================================================
data "vsphere_datacenter" "dc" {
  name = var.vsphere_datacenter
}

resource "vsphere_folder" "gtm" {
  path          = "${var.vsphere_folder_env}/gtm"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_datastore" "datastore" {
  name          = var.vm_datastore
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_compute_cluster" "cluster" {
  name          = var.vsphere_cluster
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_network" "network1" {
  name          = var.vm_network_1
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network2" {
  name          = var.vm_network_2
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network3" {
  name          = var.vm_network_3
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network4" {
  name          = var.vm_network_4
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_virtual_machine" "template_from_ovf" {
  name          = var.vm_template
  datacenter_id = data.vsphere_datacenter.dc.id
}


resource "vsphere_tag" "Application" {
  name        = "gtm"
  category_id = var.vm_tags_application
  description = "Managed by Terraform"
}
data "template_file" "vm01_do_json" {
  template = file("${path.root}/templates/bigip/do.json.tpl")
  vars = {
    local_host            = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
    license               = var.license1
    dnsServer             = "8.8.8.8"
    dnsSuffix             = "domain.com"
    ntpServer             = "0.pool.ntp.org"
    timezone              = "EDT"
    vlanExternalInterface = "1.1"
    vlanExternalTagging   = "true"
    vlanExternalTag       = "4094"
    vlanExternalIp        = "192.168.1.1/24"
    vlanInternalInterface = "1.2"
    vlanInternalTagging   = "true"
    vlanInternalTag       = "4093"
    vlanInternalIp        = "192.168.2.1/24"
    vlanHaInterface       = "1.3"
    vlanHaTagging         = "true"
    vlanHaTag             = "4092"
    vlanHaIp              = "192.168.3.1/24"
    externalGateway       = "192.168.1.1"
    internalGateway       = "192.168.2.1"
    # none,minimal,nominal,dedicated
    provisioning = <<EOF
    "avr": "none",
    "ltm": "none",
    "asm": "none",
    "apm": "none",
    "afm": "none",
    "gtm": "nominal"
    EOF
    #
  }
}

data "template_file" "vm_onboard" {
  template = file("${path.root}/templates/bigip/runtime-init.sh.tpl")
  vars = {
    onboard_log = var.onboard_log
    DO_Document = data.template_file.vm01_do_json.rendered
    #
    initVersion = "1.1.0"
    #example ATC version:
    #as3Version = "3.16.0"
    doVersion   = "1.15.0"
    as3Version  = "3.22.1"
    tsVersion   = "1.14.0"
    cfVersion   = "1.5.0"
    fastVersion = "1.4.0"
  }
}
resource "local_file" "onboard_file" {
  content  = data.template_file.vm_onboard.rendered
  filename = "${path.module}/onboard.sh"
}

resource "vsphere_virtual_machine" "gtm-01" {
  name             = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
  resource_pool_id = data.vsphere_compute_cluster.cluster.resource_pool_id
  datastore_id     = data.vsphere_datastore.datastore.id
  folder           = vsphere_folder.gtm.path

  tags = [vsphere_tag.Application.id, var.vm_tags_environment]

  num_cpus = var.vm_cpu
  memory   = var.vm_ram
  guest_id = data.vsphere_virtual_machine.template_from_ovf.guest_id

  scsi_type = data.vsphere_virtual_machine.template_from_ovf.scsi_type

  network_interface {
    network_id   = data.vsphere_network.network1.id
    adapter_type = data.vsphere_virtual_machine.template_from_ovf.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network2.id
    adapter_type = data.vsphere_virtual_machine.template_from_ovf.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network3.id
    adapter_type = data.vsphere_virtual_machine.template_from_ovf.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network4.id
    adapter_type = data.vsphere_virtual_machine.template_from_ovf.network_interface_types[0]
  }
  disk {

    label            = "${var.vm_name}.vmdk"
    size             = data.vsphere_virtual_machine.template_from_ovf.disks.0.size
    eagerly_scrub    = data.vsphere_virtual_machine.template_from_ovf.disks.0.eagerly_scrub
    thin_provisioned = data.vsphere_virtual_machine.template_from_ovf.disks.0.thin_provisioned
  }
  cdrom {
    client_device = true
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template_from_ovf.id
    customize {
      linux_options {
        host_name = "${var.vm_name}-01-${var.vsphere_folder_env}"
        domain    = var.vm_domain
      }

      network_interface {
        ipv4_address = var.f5vm01_mgmt
        ipv4_netmask = var.vm_netmask
      }
      network_interface {}
      network_interface {}
      network_interface {}
      dns_server_list = var.dns_server_list
      ipv4_gateway    = var.vm_mgmt_gw
    }
  }

}
