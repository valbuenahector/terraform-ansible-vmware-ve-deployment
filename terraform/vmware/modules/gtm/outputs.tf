locals {
  instances = {
    01 = vsphere_virtual_machine.gtm-01
  }
}

output "instances" {
  value = local.instances
}
