terraform {
  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = ">= 2.9.14"
    }
  }
}

provider "proxmox" {
  pm_api_url      = "https://PROXMOX-IP:8006/api2/json"
  pm_api_token_id = "terraform@pve!tf-token"
  pm_api_token_secret = "TOKEN_VALUE"
  pm_tls_insecure = true
}
