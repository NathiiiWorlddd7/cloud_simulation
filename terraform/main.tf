terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "minio" {
  name = "minio/minio"
}

resource "docker_container" "minio" {
  name  = "minio"
  image = docker_image.minio.image_id

  ports {
    internal = 9000
    external = 9000
  }

  ports {
    internal = 9001
    external = 9001
  }

  env = [
    "MINIO_ROOT_USER=admin",
    "MINIO_ROOT_PASSWORD=password123"
  ]

  command = ["server", "/data", "--console-address", ":9001"]
}
