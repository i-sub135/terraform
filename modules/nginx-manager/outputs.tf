output "postgres_container_name" {
  value = docker_container.postgres.name
}

output "nginx_proxy_manager_container_name" {
  value = docker_container.nginx_proxy_manager.name
}
