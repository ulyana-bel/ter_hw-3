###cloud vars
/*
variable "token" {
  type        = string
  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
}
*/

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

### vm vars

variable "vm_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "OS image family"
}

variable "vm_web_count" {
  type        = number
  default     = 2
  description = "Number of web VMs"
}

variable "vm_web_name_prefix" {
  type        = string
  default     = "web"
  description = "Prefix for web VMs"
}

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Platform ID for web VMs"
}

variable "vm_web_resources" {
  type = object({
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    disk_type     = string
  })
  default = {
    cores         = 2
    memory        = 2
    core_fraction = 20
    disk_size     = 5
    disk_type     = "network-hdd"
  }
  description = "Compute resources for web VMs"
}

variable "vm_db_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Platform ID for db VMs"
}

variable "vm_db_core_fraction" {
  type        = number
  default     = 20
  description = "Core fraction for db VMs"
}

variable "vm_db_disk_type" {
  type        = string
  default     = "network-ssd"
  description = "Disk type for db VMs"
}

variable "each_vm" {
  type = list(object({
    vm_name     = string
    cpu         = number
    ram         = number
    disk_volume = number
  }))
  default = [
    {
      vm_name     = "main"
      cpu         = 2
      ram         = 4
      disk_volume = 5
    },
    {
      vm_name     = "replica"
      cpu         = 2
      ram         = 2
      disk_volume = 5
    }
  ]
  description = "Configuration list for database VMs"
}

variable "vm_preemptible" {
  type        = bool
  default     = true
  description = "Make all VMs preemptible"
}

variable "vm_nat" {
  type        = bool
  default     = false
  description = "Enable NAT for all VMs"
}

variable "vm_serial_port_enable" {
  type        = number
  default     = 1
  description = "Enable serial port"
}

### storage vars

variable "storage_disk_count" {
  type        = number
  default     = 3
  description = "Number of additional disks for storage VM"
}

variable "storage_disk_name_prefix" {
  type        = string
  default     = "storage-disk"
  description = "Name prefix for additional disks"
}

variable "storage_disk_size" {
  type        = number
  default     = 1
  description = "Size of each additional disk in GB"
}

variable "storage_disk_type" {
  type        = string
  default     = "network-hdd"
  description = "Type of additional disks"
}

variable "vm_storage_name" {
  type        = string
  default     = "storage"
  description = "Name of storage VM"
}

variable "vm_storage_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Platform ID for storage VM"
}

variable "vm_storage_resources" {
  type = object({
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    disk_type     = string
  })
  default = {
    cores         = 2
    memory        = 2
    core_fraction = 20
    disk_size     = 5
    disk_type     = "network-hdd"
  }
  description = "Compute resources for storage VM"
}
