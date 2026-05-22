terraform {
  required_providers {
    digitalocean = {
        source = "digitalocean/digitalocean"
        version = "~> 2.0"
    }
  }
}

data "digitalocean_kubernetes_versions" "current" {}

resource "digitalocean_kubernetes_cluster" "cluster" {
  name = "k8s_cluster"
  region = var.region
  version = data.digitalocean_kubernetes_versions.current.latest_version

  ha = false

  node_pool {
    name = "worker-pool"
    size = "s-2vcpu-4gb"
    auto_scale = true
    min_nodes = 2
    max_nodes = 5

    labels = {
      enviroment = "production"
      role = "worker"
    }
  }
}

output "kube_config" {
  value     = digitalocean_kubernetes_cluster.cluster.kube_config[0].raw_config
  sensitive = true
}
