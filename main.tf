terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}


provider "docker" {}


resource "docker_image" "app" {
  name         = "ankitdxd7/docker-round:latest"
  keep_locally = true
}


resource "docker_container" "web" {
  name  = "tf-round"
  image = docker_image.app.image_id

  ports {
    internal = 80
    external = 8121
  }
}
