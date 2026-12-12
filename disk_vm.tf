resource "yandex_compute_disk" "storage_disks" {
  count = var.storage_disk_count

  name = "${var.storage_disk_name_prefix}-${count.index + 1}"
  type = var.storage_disk_type
  zone = var.default_zone
  size = var.storage_disk_size
}

resource "yandex_compute_instance" "storage" {
  name        = var.vm_storage_name
  platform_id = var.vm_storage_platform_id

  resources {
    cores         = var.vm_storage_resources.cores
    memory        = var.vm_storage_resources.memory
    core_fraction = var.vm_storage_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = var.vm_storage_resources.disk_size
      type     = var.vm_storage_resources.disk_type
    }
  }

  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage_disks
    content {
      disk_id = secondary_disk.value.id
    }
  }

  scheduling_policy {
    preemptible = var.vm_preemptible
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = var.vm_nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  metadata = {
    serial-port-enable = var.vm_serial_port_enable
    ssh-keys           = "ubuntu:${local.ssh_public_key}"
  }
}
