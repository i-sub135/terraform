module "postgres" {

  source            = "./modules/postgres"
  docker_host       = var.docker_host
  container_name    = "main-tf-pg"
  postgres_db       = "postgres"
  postgres_password = "bbcadd71-8d57"
  image             = "postgres:15"
}

module "mongo" {

  source      = "./modules/mongo"
  docker_host = var.docker_host
  password    = "bbcadd71-8d57"

}

module "mongo-express" {

  source       = "./modules/mongo-express"
  docker_host  = var.docker_host
  user         = "root"
  password     = "1234567"
  image        = "mongo-express:latest"
  exposed_port = 8081
}

module "nginx-manager" {

  source      = "./modules/nginx-manager"
  docker_host = var.docker_host
}

module "maria-db" {

  source              = "./modules/maria-db"
  docker_host         = var.docker_host
  container_name      = "main-tf-mariadb"
  maria_db            = "testdb"
  maria_user          = "testuser"
  maria_password      = "bbcadd71-8d57"
  maria_root_password = "root-bbcadd71-8d57"
  exposed_port        = 3306
}
