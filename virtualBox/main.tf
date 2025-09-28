terraform {
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "0.2.2-alpha.1"
    }
  }
}

provider "virtualbox" {}

# -------------------------------
# Ubuntu Controller
# -------------------------------
resource "virtualbox_vm" "ubuntu_controller" {
  name      = "jenkins-controller"
  image     = "https://app.vagrantup.com/ubuntu/boxes/bionic64/versions/20180903.0.0/providers/virtualbox.box"
  cpus      = 2
  memory    = "2048 mib"

  network_adapter {
    type           = "bridged"
    host_interface = "Intel(R) Wi-Fi 6E AX211 160MHz"
  }
}

# -------------------------------
# Ubuntu Agent
# -------------------------------
resource "virtualbox_vm" "ubuntu_agent" {
  name   = "jenkins-agent"
  image     = "https://app.vagrantup.com/ubuntu/boxes/bionic64/versions/20180903.0.0/providers/virtualbox.box"
  cpus      = 2
  memory = "1024 mib"

  network_adapter {
    type           = "bridged"
    host_interface = "Intel(R) Wi-Fi 6E AX211 160MHz"
  }
}

# -------------------------------
# Windows Server Core
# -------------------------------
resource "virtualbox_vm" "windows_core" {
  name   = "windows-core"
  image  = "https://api.hashicorp.cloud/vagrant/2022-08-01/gusztavvargadr/boxes/windows-server-2025-standard/versions/2506.0.0/providers/hyperv/amd64/vagrant.box"
  cpus   = 2
  memory = "1024 mib"

  network_adapter {
    type           = "bridged"
    host_interface = "Intel(R) Wi-Fi 6E AX211 160MHz"
  }
}


# -------------------------------
# Outputs
# -------------------------------
output "controller_ip" {
  value = virtualbox_vm.ubuntu_controller.network_adapter[0].ipv4_address
}

output "agent_ip" {
  value = virtualbox_vm.ubuntu_agent.network_adapter[0].ipv4_address
}

output "windows_ip" {
  value = virtualbox_vm.windows_core.network_adapter[0].ipv4_address
}
