# ============ Network ============
resource "docker_network" "npm_network" {
  name = var.npm_network
}

# ============ PostgreSQL (Database) ============
resource "docker_image" "postgres" {
  name = var.postgres_image
}

resource "docker_container" "postgres" {
  name  = "postgres-npm"
  image = docker_image.postgres.name

  env = [
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_DB=${var.postgres_database}"
  ]

  volumes {
    container_path = "/var/lib/postgresql/data"
    host_path      = var.postgres_path
  }

  networks_advanced {
    name = docker_network.npm_network.name
  }

  restart = "unless-stopped"
}

# ============ Nginx Proxy Manager ============
resource "docker_image" "nginx_proxy_manager" {
  name = var.nginx_proxy_image
}

resource "docker_container" "nginx_proxy_manager" {
  name  = "nginx-proxy-manager"
  image = docker_image.nginx_proxy_manager.name

  restart = "unless-stopped"
  depends_on = [docker_container.postgres]

  env = [
    "DB_POSTGRES_HOST=${docker_container.postgres.name}",
    "DB_POSTGRES_PORT=5432",
    "DB_POSTGRES_USER=${var.postgres_user}",
    "DB_POSTGRES_PASSWORD=${var.postgres_password}",
    "DB_POSTGRES_NAME=${var.postgres_database}",
    # "DISABLE_IPV6=true"
  ]

  ports {
    internal = 80
    external = 80
  }
  ports {
    internal = 443
    external = 443
  }
  ports {
    internal = 81
    external = 81
  }

  volumes {
    host_path      = "${var.host_path}/data"
    container_path = "/data"
  }

  volumes {
    host_path      = "${var.host_path}/letsencrypt"
    container_path = "/etc/letsencrypt"
  }

  networks_advanced {
    name = docker_network.npm_network.name
  }
}
