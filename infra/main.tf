terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "node_app" {
  name = "myapp:latest"
  build {
    context = "${path.module}/../src"
  }
}

resource "docker_container" "node_app" {
  name  = "myapp"
  image = docker_image.node_app.name
  ports {
    internal = 3000
    external = 8080
  }
}

