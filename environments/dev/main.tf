terraform {
  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "yandex" {
  folder_id = var.folder_id
  zone      = var.zone
}

data "yandex_vpc_network" "default" {
  name = var.network_name
}

data "yandex_vpc_subnet" "default" {
  name = var.subnet_name
  depends_on = [data.yandex_vpc_network.default]
}

module "vm" {
  source = "../../modules/vm"

  vm_name     = var.vm_name
  folder_id   = var.folder_id
  subnet_id   = data.yandex_vpc_subnet.default.id
  public_key  = var.public_key
  disk_size_gb = var.disk_size_gb
  resources   = var.resources
  labels      = var.labels
}

output "vm_external_ip" {
  value = module.vm.external_ip
}

output "vm_internal_ip" {
  value = module.vm.internal_ip
}