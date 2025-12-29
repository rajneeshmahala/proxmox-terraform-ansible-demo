resource "proxmox_vm_qemu" "web" {
  name        = var.vm_name
  target_node = "pve"
  clone       = "ubuntu-22-template"

  cores  = 2
  memory = 2048
  agent  = 1

  os_type = "cloud-init"

  network {
    model  = "virtio"
    bridge = "vmbr0"
  }

  ipconfig0 = "ip=${var.vm_ip}/24,gw=${var.gateway}"

  sshkeys = file("~/.ssh/id_rsa.pub")
}
