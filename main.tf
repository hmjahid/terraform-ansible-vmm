terraform {
  required_providers {
    libvirt = {
      source  = "dmacvicar/libvirt"
      version = "~> 0.7.1"
    }
    template = {
      source = "hashicorp/template"
    }
  }
}

provider "libvirt" {
  uri = "qemu:///system"
}

# Create 2 VMs using manually created disks
resource "libvirt_domain" "vm" {
  count  = 2
  name   = "vm-${count.index + 1}"
  memory = var.vm_memory
  vcpu   = var.vm_vcpu

network_interface {
  network_name   = "default"
  wait_for_lease = true
}


  disk {
    # Directly use the manually created disks
    file = "/var/lib/libvirt/images/vm${count.index + 1}.qcow2"
  }

  console {
    type        = "pty"
    target_type = "serial"
    target_port = "0"
  }

  graphics {
    type        = "vnc"
    listen_type = "address"
    autoport    = true
  }
}

# Generate Ansible inventory file using template
data "template_file" "inventory" {
  template = file("${path.module}/ansible/inventory.tpl")
  vars = {
    vm_ips = join("\n", [for d in libvirt_domain.vm : d.network_interface[0].addresses[0]])
  }
}

resource "local_file" "inventory" {
  content  = data.template_file.inventory.rendered
  filename = "${path.module}/ansible/inventory.ini"
}

output "vm_ips" {
  value = [for d in libvirt_domain.vm : d.network_interface[0].addresses[0]]
}
