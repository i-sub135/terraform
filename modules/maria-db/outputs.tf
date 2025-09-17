output "container_name" {
  value = docker_container.mariadb.name
  description = "The name of the MariaDB container"
}

output "container_id" {
  value = docker_container.mariadb.id
  description = "The ID of the MariaDB container"
}

output "exposed_port" {
  value = var.exposed_port
  description = "The external port exposed for MariaDB"
}

output "database_name" {
  value = var.maria_db
  description = "The name of the created database"
}

output "database_user" {
  value = var.maria_user
  description = "The MariaDB user"
}
