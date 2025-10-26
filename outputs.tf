output "vm_ips1" {
  description = "IP addresses of created VMs"
  value       = [for d in libvirt_domain.vm : d.network_interface[0].addresses[0]]
}
