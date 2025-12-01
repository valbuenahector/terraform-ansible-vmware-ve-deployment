locals {
  instances = {
    01 = vsphere_virtual_machine.instance-01
    02 = vsphere_virtual_machine.instance-02
  }
}

output "instances" {
  value = local.instances
}
