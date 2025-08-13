resource "docker_image" "mongo-express" {
  name = var.image
}

resource "docker_container" "mongo-express" {

  #   initial set container & immage
  name  = var.container_name
  image = docker_image.mongo-express.name

  # set environment
  env = [
    "ME_CONFIG_MONGODB_ADMINUSERNAME=${var.user}",
    "ME_CONFIG_MONGODB_ADMINPASSWORD=${var.password}",
    "ME_CONFIG_MONGODB_SERVER = ${var.container_name}",
    "ME_CONFIG_MONGODB_URL = mongodb://root:bbcadd71-8d57@host.docker.internal:27017/?authSource=admin",
    # "ME_CONFIG_MONGODB_URL = mongodb://${var.user}:${var.password}@localhost:27017/${var.databases}",
  ]

  # set exposed port
  ports {
    internal = 8081
    external = var.exposed_port
  }

  
  restart = "unless-stopped"

}
