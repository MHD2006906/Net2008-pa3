terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}


resource "docker_network" "pa3_network" {
  name = "pa3-net"
}

resource "docker_volume" "pa3_volume" {
  name = "pa3-out"
}


resource "docker_image" "report" {
  name = "debian:bookworm-slim"
}

resource "docker_container" "pa3_report" {
  name  = "pa3-report"
  image = docker_image.report.image_id

  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.report_port
  }

  networks_advanced {
    name = docker_network.pa3_network.name
  }

  volumes {
    volume_name    = docker_volume.pa3_volume.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  depends_on = [docker_container.pa3_app]
}


resource "docker_container" "pa3_app" {
  name     = "pa3-app"
  image    = "net2008-pa3:1.0"
  must_run = false

  command = ["/data/access.log", "/out"]

  networks_advanced {
    name = docker_network.pa3_network.name
  }

  volumes {
    host_path      = abspath("${path.module}/../data")
    container_path = "/data"
    read_only      = true
  }

  volumes {
    volume_name    = docker_volume.pa3_volume.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}
