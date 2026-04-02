output "vm_id" {
  description = "ID of the created VM"
  value       = yandex_compute_instance.this.id
}

output "vm_name" {
  description = "Name of the created VM"
  value       = yandex_compute_instance.this.name
}

output "external_ip" {
  description = "External IP address of the VM"
  value       = yandex_compute_instance.this.network_interface[0].nat_ip_address
}

output "internal_ip" {
  description = "Internal IP address of the VM"
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}