variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "image_id" {
  description = "Image ID for the VM"
  type        = string
  default     = "fd87va5cc00gaq2f5qfb" # Ubuntu 22.04 LTS
}

variable "subnet_id" {
  description = "Subnet ID for the VM"
  type        = string
}

variable "public_key" {
  description = "SSH public key for VM access"
  type        = string
  sensitive   = true
}

variable "disk_size_gb" {
  description = "Size of the boot disk in GB"
  type        = number
  default     = 20
}

variable "platform_id" {
  description = "Platform ID for the VM"
  type        = string
  default     = "standard-v3"
}

variable "resources" {
  description = "Resources (cores, memory) for the VM"
  type = object({
    cores         = number
    memory        = number
    core_fraction = number
  })
  default = {
    cores         = 2
    memory        = 4
    core_fraction = 20
  }
}

variable "labels" {
  description = "Labels to assign to the VM"
  type        = map(string)
  default     = {}
}