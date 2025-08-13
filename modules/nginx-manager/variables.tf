variable "docker_host" {
  description = "Docker host URL"
  type        = string
  default     = "ssh://wsl.machine"
}

# ============ Network ============
variable "npm_network" {
  type    = string
  default = "npm_network"
}

# ============ PostgreSQL ============
variable "postgres_image" {
  type    = string
  default = "postgres:latest"
}

variable "postgres_user" {
  type    = string
  default = "npm"
}

variable "postgres_password" {
  type    = string
  default = "npmpass"
}

variable "postgres_database" {
  type    = string
  default = "npm"
}

variable "postgres_path" {
  type    = string
  default = "/home/iyan/docker-dir/npm-postgres"
}

# ============ Nginx Proxy Manager ============
variable "nginx_proxy_image" {
  type    = string
  default = "jc21/nginx-proxy-manager:latest"
}

variable "host_path" {
  type    = string
  default = "/home/iyan/docker-dir/npm"
}
