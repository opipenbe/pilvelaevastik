vms = {
  "t-cp1.pipenberg.eu" = {
    memory = "4096"
    cpus = "4"
    ip = "172.16.90.11"
    network_cidr = "24"
    dns_server1 = "172.16.90.1"
    dns_server2 = "172.16.90.2"
    ntp_servers = ["172.16.90.1"]
    gw_ip = "172.16.90.1"
    root_disk_size = "102400"    
    labels = {
          "topology.kubernetes.io/zone" = "a"
        },
    "talos" = {
      node_role = "control-plane",
      enable_systemdisk_encryption = false
      talos_image = "factory.talos.dev/metal-installer/88d1f7a5c4f1d3aba7df787c448c1d3d008ed29cfb34af53fa0df4336a56040b:v1.15.0"
    }
  },
#  "t-cp2.pipenberg.eu" = {
#    memory = "4096"
#    cpus = "4"
#    ip = "172.16.90.12"
#    network_cidr = "24"
#    dns_server1 = "172.16.90.1"
#    dns_server2 = "172.16.90.2"
#    ntp_servers = ["172.16.90.1"]
#    gw_ip = "172.16.90.1"
#    root_disk_size = "102400"
#        
#    "pve" = {
#      node_name = "b-hv"
#      vm_storage = "ssd"
#      template_storage = "local"
#    },
#    
#    labels = {
#          "topology.kubernetes.io/zone" = "b"
#        },
#    "talos" = {
#      node_role = "control-plane",
#      enable_systemdisk_encryption = true
#      talos_image = "factory.talos.dev/nocloud-installer-secureboot/48543e3f1d9a047be0aef499aa4c901ad1608294c426ebe88b574c1e38cbb4be:v1.14.1"
#    }
#  },
#  "t-cp3.pipenberg.eu" = {
#    memory = "4096"
#    cpus = "4"
#    ip = "172.16.90.13"
#    network_cidr = "24"
#    dns_server1 = "172.16.90.1"
#    dns_server2 = "172.16.90.2"
#    ntp_servers = ["172.16.90.1"]
#    gw_ip = "172.16.90.1"
#    root_disk_size = "102400"
#        
#    "pve" = {
#      node_name = "c-hv"
#      vm_storage = "ssd"
#      template_storage = "local"
#    },    
#    labels = {
#          "topology.kubernetes.io/zone" = "c"
#        },
#    "talos" = {
#      node_role = "control-plane",
#      enable_systemdisk_encryption = true
#      talos_image = "factory.talos.dev/nocloud-installer-secureboot/48543e3f1d9a047be0aef499aa4c901ad1608294c426ebe88b574c1e38cbb4be:v1.14.1"
#    }
#  },
#  "t-w1.pipenberg.eu" = {
#    memory = "2048"
#    cpus = "2"
#    ip = "172.16.90.14"
#    network_cidr = "24"
#    dns_server1 = "172.16.90.1"
#    dns_server2 = "172.16.90.2"
#    ntp_servers = ["172.16.90.1"]
#    gw_ip = "172.16.90.1"
#    root_disk_size = "102400"
#    "pve" = {
#      node_name = "b-hv"
#      vm_storage = "ssd"
#      template_storage = "local"
#    },
#    labels = {
#          "topology.kubernetes.io/zone" = "b",
#        },
#    "talos" = {
#      node_role = "worker"
#      enable_systemdisk_encryption = true
#    }
#    "kubernetes" = {
#      infra_node = false
#    }
#  },
  "t-w2.pipenberg.eu" = {
    memory = "6192"
    cpus = "4"
    ip = "172.16.90.15"
    network_cidr = "24"
    dns_server1 = "172.16.90.1"
    dns_server2 = "172.16.90.2"
    ntp_servers = ["172.16.90.1"]
    gw_ip = "172.16.90.1"
    root_disk_size = "102400"  
    data_disk1_size = "153600"    
    "pve" = {
      node_name = "b-hv"
      vm_storage = "ssd"
      template_storage = "local"
    },
    labels = {
          "topology.kubernetes.io/zone" = "b",
          "node.longhorn.io/create-default-disk" = true
        },
    "talos" = {
      node_role = "worker"
      enable_systemdisk_encryption = false
    }
    "kubernetes" = {
      infra_node = true
    }
  },
  "t-w3.pipenberg.eu" = {
    memory = "6192"
    cpus = "4"
    ip = "172.16.90.16"
    network_cidr = "24"
    dns_server1 = "172.16.90.1"
    dns_server2 = "172.16.90.2"
    ntp_servers = ["172.16.90.1"]
    gw_ip = "172.16.90.1"
    root_disk_size = "102400"  
    data_disk1_size = "153600"   
    "pve" = {
      node_name = "c-hv"
      vm_storage = "ssd"
      template_storage = "local"
    },
    
    labels = {
          "topology.kubernetes.io/zone" = "c",
          "node.longhorn.io/create-default-disk" = true,
        },
    "talos" = {
      node_role = "worker"
      enable_systemdisk_encryption = true
    }
    "kubernetes" = {
      infra_node = true
    }
  },

  "t-w4.pipenberg.eu" = {
    memory = "6192"
    cpus = "4"
    ip = "172.16.90.17"
    network_cidr = "24"
    dns_server1 = "172.16.90.1"
    dns_server2 = "172.16.90.2"
    ntp_servers = ["172.16.90.1"]
    gw_ip = "172.16.90.1"
    root_disk_size = "102400"
    data_disk1_size = "131072"
        
    "pve" = {
      node_name = "c-hv"
      vm_storage = "ssd"
      template_storage = "local"
    },
    labels = {
          "topology.kubernetes.io/zone" = "c",
          "node.longhorn.io/create-default-disk" = false
        },
    "talos" = {
      node_role = "worker"
      enable_systemdisk_encryption = false
    }
  },
  "t-w5.pipenberg.eu" = {
    memory = "6192"
    cpus = "4"
    ip = "172.16.90.18"
    network_cidr = "24"
    dns_server1 = "172.16.90.1"
    dns_server2 = "172.16.90.2"
    ntp_servers = ["172.16.90.1"]
    gw_ip = "172.16.90.1"
    root_disk_size = "102400"
    data_disk1_size = "131072" 
    "pve" = {
      node_name = "b-hv"
      vm_storage = "ssd"
      template_storage = "local"
    },
    
    labels = {
          "topology.kubernetes.io/zone" = "b",
          "node.longhorn.io/create-default-disk" = false
        },
    "talos" = {
      node_role = "worker"
      enable_systemdisk_encryption = false
    }
  }
#  "t-w6.pipenberg.eu" = {
#    memory = "2048"
#    cpus = "2"
#    ip = "172.16.90.19"
#    network_cidr = "24"
#    dns_server1 = "172.16.90.1"
#    dns_server2 = "172.16.90.2"
#    ntp_servers = ["172.16.90.1"]
#    gw_ip = "172.16.90.1"
#    root_disk_size = "102400"
#        
#    "pve" = {
#      node_name = "c-hv"
#      vm_storage = "ssd"
#      template_storage = "local"
#    },
#    labels = {
#          "topology.kubernetes.io/zone" = "c",
#          "node.longhorn.io/create-default-disk" = false
#        },
#    "talos" = {
#      node_role = "worker"
#      enable_systemdisk_encryption = true
#    }
#  }
}
### TOFU ###
tofu_s3_backend_bucket = "tclu-tofu"
tofu_s3_backend_key = "tclu/state/tofu.tfstate"
### Talos/K8S variables ###
talos_k8s_cluster_name = "T-CLU"
talos_k8s_cluster_endpoint = "https://t-clu.pipenberg.eu:6443"
talos_k8s_cluster_vip = "172.16.90.10"
image_registry_mirror = "https://registry.pipenberg.eu"
talos_version = "1.14.1"
talos_image = "factory.talos.dev/nocloud-installer/94594e93c49290ea8e249b18305392ed73694e4c20c867df6237a0e530d8936f:v1.15.0"
k8s_version = "1.38.0"
k8s_host_network = "172.16.90.0/24"
mgmt_network = "172.16.88.0/24"
### Cilium variables ###
cilium_version = "1.20.2"
cilium_peer_router_ip = "172.16.90.1"
cilium_peer_router_asn = "64500"
### Flux variables ###
flux_version = "2.9.5"
git_repo = "https://github.com/opipenbe/pilvelaevastik.git"
git_branch = "nova"
flux_bootstrap_path = "clusters/live"
