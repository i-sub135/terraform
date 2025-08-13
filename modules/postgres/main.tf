resource "docker_image" "postgres" {
  name = var.image
}

resource "docker_container" "postgres" {

  #   initial set container & immage
  name  = var.container_name
  image = docker_image.postgres.name

  # set environment
  env = [
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_DB=${var.postgres_db}"
  ]

  # set exposed port
  ports {
    internal = 5432
    external = var.exposed_port
  }

  # set presistance paath
  volumes {
    container_path = "/var/lib/postgresql/data"
    host_path      = var.internal_path

  }

  restart = "unless-stopped"

}
