resource "google_redis_instance" "gitlab_redis" {
  name           = "gitlab-redis"
  tier           = "BASIC"
  memory_size_gb = 1
  region         = "europe-west1"

  authorized_network = google_compute_network.vpc.id
  redis_version       = "REDIS_7_2"

  depends_on = [google_service_networking_connection.private_vpc_connection]
}

output "redis_host" {
  value = google_redis_instance.gitlab_redis.host
}
