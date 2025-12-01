#===============================================================================
# vSphere Data
#===============================================================================
data "vsphere_datacenter" "dc" {
  name = var.vsphere_datacenter
}

resource "vsphere_folder" "folder" {
  path          = "${var.vsphere_folder_env}/${var.vm_folder}/${var.vm_name}"
  type          = "vm"
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_datastore" "datastore1" {
  name          = var.vm_datastore1
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_datastore" "datastore2" {
  name          = var.vm_datastore2
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_compute_cluster" "cluster" {
  name          = var.vsphere_cluster
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_network" "network1" {
  name          = var.vm_networks["network1"]
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network2" {
  name          = var.vm_networks["network2"]
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network3" {
  name          = var.vm_networks["network3"]
  datacenter_id = data.vsphere_datacenter.dc.id
}
data "vsphere_network" "network4" {
  name          = var.vm_networks["network4"]
  datacenter_id = data.vsphere_datacenter.dc.id
}

data "vsphere_virtual_machine" "template" {
  name          = var.vm_template
  datacenter_id = data.vsphere_datacenter.dc.id
}

resource "vsphere_tag" "Application" {
  name        = var.vm_name
  category_id = var.vm_tags_application
  description = "Managed by Terraform"
}


resource "vsphere_virtual_machine" "instance-01" {
  name             = "${var.vm_name}-01-${var.vsphere_folder_env}.${var.vm_domain}"
  resource_pool_id = data.vsphere_compute_cluster.cluster.resource_pool_id
  datastore_id     = data.vsphere_datastore.datastore1.id
  folder           = vsphere_folder.folder.path
  tags             = [vsphere_tag.Application.id, var.vm_tags_environment]

  num_cpus = var.vm_cpu
  memory   = var.vm_memory
  guest_id = data.vsphere_virtual_machine.template.guest_id

  scsi_type = data.vsphere_virtual_machine.template.scsi_type

  network_interface {
    network_id   = data.vsphere_network.network1.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network2.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network3.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network4.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  disk {
    # name             = "disk0"
    label            = "${var.vm_name}0.vmdk"
    size             = var.vm_disk_size != "" ? var.vm_disk_size : data.vsphere_virtual_machine.template.disks.0.size
    eagerly_scrub    = data.vsphere_virtual_machine.template.disks.0.eagerly_scrub
    thin_provisioned = data.vsphere_virtual_machine.template.disks.0.thin_provisioned
  }
  cdrom {
    client_device = true
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template.id
    linked_clone  = var.vm_linked_clone
    customize {
      linux_options {
        host_name = "${var.vm_name}-01-${var.vsphere_folder_env}"
        domain    = var.vm_domain
      }

      network_interface {
        ipv4_address = var.vm_mgmt_ip1
        ipv4_netmask = var.vm_mgmt_netmask
      }
      network_interface {}
      network_interface {}
      network_interface {}
      // net_mgmt_addr = "${var.vm_mgmt_ip1}/${var.vm_mgmt_netmask}"
      dns_server_list = var.dns_server_list
      ipv4_gateway    = var.vm_mgmt_gw
    }
  }

}
resource "vsphere_virtual_machine" "instance-02" {
  name             = "${var.vm_name}-02-${var.vsphere_folder_env}.${var.vm_domain}"
  resource_pool_id = data.vsphere_compute_cluster.cluster.resource_pool_id
  datastore_id     = data.vsphere_datastore.datastore2.id
  folder           = vsphere_folder.folder.path
  tags             = [vsphere_tag.Application.id, var.vm_tags_environment]

  num_cpus = var.vm_cpu
  memory   = var.vm_memory
  guest_id = data.vsphere_virtual_machine.template.guest_id

  scsi_type = data.vsphere_virtual_machine.template.scsi_type

  network_interface {
    network_id   = data.vsphere_network.network1.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network2.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network3.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  network_interface {
    network_id   = data.vsphere_network.network4.id
    adapter_type = data.vsphere_virtual_machine.template.network_interface_types[0]
  }
  disk {
    # name             = "disk0"
    label            = "${var.vm_name}0.vmdk"
    size             = var.vm_disk_size != "" ? var.vm_disk_size : data.vsphere_virtual_machine.template.disks.0.size
    eagerly_scrub    = data.vsphere_virtual_machine.template.disks.0.eagerly_scrub
    thin_provisioned = data.vsphere_virtual_machine.template.disks.0.thin_provisioned
  }
  cdrom {
    client_device = true
  }

  clone {
    template_uuid = data.vsphere_virtual_machine.template.id
    linked_clone  = var.vm_linked_clone
    customize {
      linux_options {
        host_name = "${var.vm_name}-02-${var.vsphere_folder_env}"
        domain    = var.vm_domain
      }

      network_interface {
        ipv4_address = var.vm_mgmt_ip2
        ipv4_netmask = var.vm_mgmt_netmask
      }
      network_interface {}
      network_interface {}
      network_interface {}
      // net_mgmt_addr = "${var.vm_mgmt_ip2}/${var.vm_mgmt_netmask}"
      dns_server_list = var.dns_server_list
      ipv4_gateway    = var.vm_mgmt_gw
    }
  }

}
