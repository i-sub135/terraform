variable "container_name" {
  description = "The name of the container"
  type        = string
  default     = "terraform-mongo-express"
}
variable "user" {
  description = "The user to use for the container"
  type        = string
  default     = "root"
}


variable "password" {
  sensitive = true
}

variable "databases" {
  description = "The databases to create in the container"
  type        = string
  default     = "database"
}

variable "image" {
  description = "The image to use for the container"
  type        = string
  default     = "mongo-express:latst"
}

variable "exposed_port" {
  description = "The port to use for the container"
  type        = number
  default     = 8081
}

variable "internal_path" {
  description = "The directory to use for the container"
  type        = string
  default     = "/home/iyan/docker-dir/mongo"
}

variable "docker_host" {
  description = "Docker host URL"
  type        = string
  default     = "ssh://wsl.machine"
}
