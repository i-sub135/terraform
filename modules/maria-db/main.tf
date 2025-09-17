resource "docker_image" "mariadb" {
  name = var.image
}

resource "docker_container" "mariadb" {

  #   initial set container & immage
  name  = var.container_name
  image = docker_image.mariadb.name

  # set environment
  env = [
    "MYSQL_ROOT_PASSWORD=${var.maria_root_password}",
    "MYSQL_DATABASE=${var.maria_db}",
    "MYSQL_USER=${var.maria_user}",
    "MYSQL_PASSWORD=${var.maria_password}"
  ]

  # set exposed port
  ports {
    internal = 3306
    external = var.exposed_port
  }

  # set presistance paath
  volumes {
    container_path = "/var/lib/mysql"
    host_path      = var.internal_path

  }

  restart = "unless-stopped"

}
