variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
  default     = "ru-central1-a"
}

variable "network_name" {
  description = "Name of the existing network"
  type        = string
  default     = "default"
}

variable "subnet_name" {
  description = "Name of the existing subnet"
  type        = string
  default     = "default-ru-central1-a"
}

variable "vm_name" {
  description = "Name of the VM"
  type        = string
  default     = "dev-vm"
}

variable "public_key" {
  description = "SSH public key"
  type        = string
  sensitive   = true
}

variable "disk_size_gb" {
  description = "Boot disk size"
  type        = number
  default     = 20
}

variable "resources" {
  description = "VM resources"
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
  description = "Labels for the VM"
  type        = map(string)
  default = {
    environment = "dev"
    managed_by  = "terraform"
  }
}