resource "docker_image" "mongo" {
  name = var.image
}

# Buat volume persisten bernama
resource "docker_volume" "mongo_data" {
  name = "mongo_presistance"
  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "docker_container" "mongo" {

  #   initial set container & immage
  name  = var.container_name
  image = docker_image.mongo.name

  # set environment
  env = [
    "MONGO_INITDB_ROOT_USERNAME=${var.user}",
    "MONGO_INITDB_ROOT_PASSWORD=${var.password}",
  ]

  # set exposed port
  ports {
    internal = 27017
    external = var.exposed_port
  }

  # set presistance paath
  volumes {
    container_path = "/data/db"
    volume_name    = docker_volume.mongo_data.name
    host_path      = var.internal_path

  }

  restart = "unless-stopped"

}
