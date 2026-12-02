terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

# Custom Docker network
resource "docker_network" "validation_network" {
  name   = "validation-network"
  driver = "bridge"
}

# Nginx Docker image
resource "docker_image" "nginx" {
  name = "nginx:alpine"
}

# Alpine Docker image
resource "docker_image" "alpine" {
  name = "alpine:3.22"
}

# Nginx web server
resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.validation_network.name
  }

  mounts {
    type      = "bind"
    source    = abspath("${path.module}/index.html")
    target    = "/usr/share/nginx/html/index.html"
    read_only = true
  }
}

# Alpine automated test client
resource "docker_container" "test_client" {
  name  = "test-client"
  image = docker_image.alpine.image_id

  command = ["tail", "-f", "/dev/null"]

  networks_advanced {
    name = docker_network.validation_network.name
  }
}
