resource "proxmox_virtual_environment_container" "gpu_host" {
  description = "GPU lxc container"

  node_name = "server"
  vm_id     = 1234

  # tags stored alphabetically. Keep that in mind otherwise your plan always have diff
  tags = [
    "debian13",
    "gpu",
    "gpu_host",
    "lxc"
  ]
  # TODO: Replace with full clone false
  clone {
    vm_id = 9999
  }

  unprivileged = true

  initialization {
    hostname = "gpu-debian-container"

    ip_config {
      ipv4 {
        address = "192.168.0.208/24"
        gateway = "192.168.0.1"
      }
    }
  }

  network_interface {
    name = "eth0"
  }

  memory {
    swap      = 0
    dedicated = 32768
  }

  cpu {
    limit = 2
  }

  lifecycle {
    ignore_changes = [
      device_passthrough
    ]
  }

  device_passthrough {
    path = "/dev/nvidia0"
  }

  device_passthrough {
    path = "/dev/nvidiactl"
  }

  device_passthrough {
    path = "/dev/nvidia-uvm"
  }

  device_passthrough {
    path = "/dev/nvidia-uvm-tools"
  }

  device_passthrough {
    path = "/dev/dri/renderD128"
  }

  disk {
    datastore_id = "nvme-thin"
    size         = 16
  }

  mount_point {
    backup = true
    path   = "/mnt/data"
    size   = "100G"
    volume = "hdd1"
  }

  features {
    nesting = true
  }

}