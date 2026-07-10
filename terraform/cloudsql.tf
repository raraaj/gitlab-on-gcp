resource "google_sql_database_instance" "gitlab_db" {
  name             = "gitlab-db"
  database_version = "POSTGRES_15"
  region           = "europe-west1"

  depends_on = [google_service_networking_connection.private_vpc_connection]

  settings {
    tier              = "db-custom-1-3840"
    availability_type = "ZONAL"
    disk_size         = 20
    disk_type         = "PD_SSD"

    ip_configuration {
      ipv4_enabled    = false
      private_network = google_compute_network.vpc.id
    }

    backup_configuration {
      enabled                        = true
      point_in_time_recovery_enabled = true
      start_time                     = "03:00"
    }
  }

  deletion_protection = false
}

resource "google_sql_database" "gitlabhq_production" {
  name     = "gitlabhq_production"
  instance = google_sql_database_instance.gitlab_db.name
}

resource "google_sql_user" "gitlab_user" {
  name     = "gitlab"
  instance = google_sql_database_instance.gitlab_db.name
  password = "GitlabDbPass123!"
}

output "cloudsql_private_ip" {
  value = google_sql_database_instance.gitlab_db.private_ip_address
}

resource "google_sql_database" "gitlab_gke_db" {
  name     = "gitlabhq_gke"
  instance = google_sql_database_instance.gitlab_db.name
}
