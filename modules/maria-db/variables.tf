variable "container_name" {
  description = "The name of the container"
  type        = string
  default     = "terraform-mariadb"
}
variable "maria_user" {
  description = "The user to use for the container"
  type        = string
  default     = "mariauser"
}


variable "maria_password" {
  description = "The password for MariaDB user"
  type        = string
  sensitive   = true
}

variable "maria_root_password" {
  description = "The root password for MariaDB"
  type        = string
  sensitive   = true
}

variable "maria_db" {
  description = "The database name to create"
  type        = string
}

variable "image" {
  description = "The image to use for the container"
  type        = string
  default     = "mariadb:latest"
}

variable "exposed_port" {
  description = "The port to use for the container"
  type        = number
  default     = 3306
}

variable "internal_path" {
  description = "The directory to use for the container"
  type        = string
  default     = "/home/iyan/docker-dir/mariadb/data"
}

variable "docker_host" {
  description = "Docker host URL"
  type        = string
  default     = "ssh://wsl.machine"
}
