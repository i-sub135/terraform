variable "container_name" {
  description = "The name of the container"
  type        = string
  default     = "terraform-postgres"
}
variable "postgres_user" {
  description = "The user to use for the container"
  type        = string
  default     = "postgres"
}


variable "postgres_password" {
  sensitive = true
}

variable "postgres_db" {}

variable "image" {
  description = "The image to use for the container"
  type        = string
  default     = "postgres:latest"
}

variable "exposed_port" {
  description = "The port to use for the container"
  type        = number
  default     = 5432
}

variable "internal_path" {
  description = "The directory to use for the container"
  type        = string
  default     = "/home/iyan/docker-dir/postgresql/data"
}

variable "docker_host" {
  description = "Docker host URL"
  type        = string
  default     = "ssh://wsl.machine"
}
