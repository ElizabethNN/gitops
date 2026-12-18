resource "proxmox_virtual_environment_container" "vpn" {
  description = "Russian VPN for Vietnamese friend"

  node_name = "server"
  vm_id     = 51820

  # tags stored alphabetically. Keep that in mind otherwise your plan always have diff
  tags = [
    "debian13",
    "vpn",
    "lxc"
  ]
  clone {
    full = false
    vm_id = 9999
  }

  unprivileged = true

  initialization {
    hostname = "vpn-debian-container"

    ip_config {
      ipv4 {
        address = "192.168.0.207/24"
        gateway = "192.168.0.1"
      }
    }
  }

  network_interface {
    name = "eth0"
  }

  memory {
    swap      = 0
    dedicated = 2048
  }

  cpu {
    limit = 2
  }

  disk {
    datastore_id = "nvme-thin"
    size         = 4
  }

}